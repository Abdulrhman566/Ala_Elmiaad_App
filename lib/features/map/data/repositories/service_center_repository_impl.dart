import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/repositories/service_center_repository.dart';
import '../models/service_center_model.dart';
import 'demo_service_centers.dart';

@LazySingleton(as: ServiceCenterRepository)
class ServiceCenterRepositoryImpl implements ServiceCenterRepository {
  ServiceCenterRepositoryImpl(this._firestore);

  final FirebaseFirestore _firestore;

  Box<ServiceCenterModel> get _box =>
      Hive.box<ServiceCenterModel>(HiveBoxes.serviceCenters);

  Future<void> _seedIfEmpty() async {
    if (_box.isNotEmpty) return;
    for (final c in demoServiceCenters) {
      await _box.put(c.id, c);
    }
  }

  @override
  Stream<List<ServiceCenterEntity>> watch() async* {
    await _seedIfEmpty();
    yield _box.values.toList();
    await for (final _ in _box.watch()) {
      yield _box.values.toList();
    }
  }

  @override
  Future<bool> refresh() async {
    try {
      final snapshot = await _firestore
          .collection(FirestoreCollections.serviceCenters)
          .get()
          .timeout(AppConstants.firestoreTimeout);
      if (snapshot.metadata.isFromCache) return false;
      if (snapshot.docs.isEmpty) return true; // نسيب المراكز التجريبية
      final ids = <String>{};
      for (final doc in snapshot.docs) {
        ids.add(doc.id);
        await _box.put(
          doc.id,
          ServiceCenterModel.fromMap({...doc.data(), 'id': doc.id, 'synced': true}),
        );
      }
      for (final key in _box.keys.toList()) {
        if (!ids.contains(key)) await _box.delete(key);
      }
      return true;
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
  }
}
