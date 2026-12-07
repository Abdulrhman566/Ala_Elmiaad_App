import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

import '../constants/app_constants.dart';

/// طبقة Offline-first لمجموعة واحدة:
/// - الكتابة بتروح Hive فوراً بـ synced=false، وبعدها بنحاول نبعتها لـ Firestore.
/// - المسح بيتسجّل في قايمة "مسح معلّق" لحد ما Firestore يأكده.
/// - [sync] بتعيد المحاولة وبتسحب أي تغييرات جاية من أجهزة تانية.
class SyncedCollection<M> {
  SyncedCollection({
    required this.name,
    required this.box,
    required this.meta,
    required this.remote,
    required this.idOf,
    required this.userIdOf,
    required this.isSynced,
    required this.withSynced,
    required this.toFirestore,
    required this.fromMap,
  });

  final String name;
  final Box<M> box;
  final Box<dynamic> meta;
  final CollectionReference<Map<String, dynamic>> remote;
  final String Function(M) idOf;
  final String Function(M) userIdOf;
  final bool Function(M) isSynced;
  final M Function(M, bool) withSynced;
  final Map<String, dynamic> Function(M) toFirestore;
  final M Function(Map<String, dynamic>) fromMap;

  String get _pendingKey => 'pending_delete_$name';

  List<String> _pendingDeletes() =>
      List<String>.from(meta.get(_pendingKey, defaultValue: <String>[]) as List);

  Future<void> _addPending(String id) async {
    final ids = _pendingDeletes();
    if (!ids.contains(id)) await meta.put(_pendingKey, [...ids, id]);
  }

  Future<void> _removePending(String id) async {
    final ids = _pendingDeletes()..remove(id);
    await meta.put(_pendingKey, ids);
  }

  List<M> readAll(String uid) =>
      box.values.where((m) => userIdOf(m) == uid).toList();

  M? find(String id) => box.get(id);

  Stream<List<M>> watch(String uid) async* {
    yield readAll(uid);
    await for (final _ in box.watch()) {
      yield readAll(uid);
    }
  }

  Stream<void> get changes => box.watch().map((_) {});

  int pendingCount(String uid) =>
      readAll(uid).where((m) => !isSynced(m)).length + _pendingDeletes().length;

  /// بيحفظ محلياً فوراً (من غير ما يستنى النت) وبيبعت في الخلفية.
  Future<void> save(M model) async {
    final local = withSynced(model, false);
    await box.put(idOf(local), local);
    unawaited(_push(local));
  }

  Future<void> delete(String id) async {
    final existing = box.get(id);
    await box.delete(id);
    if (existing == null) return; // عمره ما اتسجّل، مفيش حاجة تتمسح من Firestore
    await _addPending(id);
    unawaited(_pushDelete(id));
  }

  Future<void> deleteWhere(String uid, bool Function(M) test) async {
    final ids = readAll(uid).where(test).map(idOf).toList();
    for (final id in ids) {
      await delete(id);
    }
  }

  Future<bool> _push(M model) async {
    final id = idOf(model);
    try {
      await remote
          .doc(id)
          .set(toFirestore(model))
          .timeout(AppConstants.firestoreTimeout);
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
    // لو المستخدم عدّل السجل أثناء الإرسال، نسيبه synced=false ويتبعت تاني.
    final current = box.get(id);
    if (current != null && current == model) {
      await box.put(id, withSynced(current, true));
    }
    return true;
  }

  Future<bool> _pushDelete(String id) async {
    try {
      await remote.doc(id).delete().timeout(AppConstants.firestoreTimeout);
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
    await _removePending(id);
    return true;
  }

  Future<bool> sync(String uid) async {
    for (final id in _pendingDeletes()) {
      if (!await _pushDelete(id)) return false;
    }
    for (final model in readAll(uid).where((m) => !isSynced(m))) {
      if (!await _push(model)) return false;
    }
    return _pull(uid);
  }

  Future<bool> _pull(String uid) async {
    try {
      final snapshot = await remote
          .where('userId', isEqualTo: uid)
          .get()
          .timeout(AppConstants.firestoreTimeout);
      // نتيجة من الكاش = مفيش اتصال فعلي، فمنعدّلش حاجة بناءً عليها.
      if (snapshot.metadata.isFromCache) return false;

      final pendingDeletes = _pendingDeletes().toSet();
      final remoteIds = <String>{};
      for (final doc in snapshot.docs) {
        remoteIds.add(doc.id);
        if (pendingDeletes.contains(doc.id)) continue;
        final local = box.get(doc.id);
        if (local != null && !isSynced(local)) continue; // تعديل محلي أحدث
        final incoming = fromMap({...doc.data(), 'id': doc.id, 'synced': true});
        if (local == incoming) continue;
        await box.put(doc.id, incoming);
      }
      // اتمسح من جهاز تاني.
      for (final model in readAll(uid)) {
        if (isSynced(model) && !remoteIds.contains(idOf(model))) {
          await box.delete(idOf(model));
        }
      }
      return true;
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
  }
}
