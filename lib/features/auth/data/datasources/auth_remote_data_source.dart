import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Stream<User?> authStateChanges();

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String languageCode,
  });

  Future<UserModel> login({
    required String email,
    required String password,
    required String fallbackLanguageCode,
  });

  Future<void> logout();

  /// true لو Firestore أكّد الكتابة، false لو مفيش نت (هتتبعت لما يرجع).
  Future<bool> updateLanguage(String uid, String languageCode);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection(FirestoreCollections.users).doc(uid);

  @override
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  @override
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String languageCode,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user!;
    await user.updateDisplayName(name);

    final model = UserModel(
      uid: user.uid,
      email: email,
      name: name,
      languageCode: languageCode,
      createdAt: DateTime.now(),
    );
    return _pushUser(model);
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
    required String fallbackLanguageCode,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user!;
    final fromAuth = UserModel(
      uid: user.uid,
      email: user.email ?? email,
      name: user.displayName ?? '',
      languageCode: fallbackLanguageCode,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
    );

    try {
      final snapshot =
          await _doc(user.uid).get().timeout(AppConstants.firestoreTimeout);
      final data = snapshot.data();
      if (snapshot.exists && data != null) {
        return UserModel.fromMap({...data, 'uid': user.uid})
            .copyWith(synced: true);
      }
      // حساب قديم من غير مستند: ننشئه.
      return await _pushUser(fromAuth);
    } on TimeoutException {
      return fromAuth;
    } on FirebaseException {
      return fromAuth;
    }
  }

  @override
  Future<void> logout() => _auth.signOut();

  @override
  Future<bool> updateLanguage(String uid, String languageCode) async {
    try {
      await _doc(uid)
          .set({'language': languageCode}, SetOptions(merge: true))
          .timeout(AppConstants.firestoreTimeout);
      return true;
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
  }

  /// بيكتب مستند المستخدم. لو مفيش نت بيرجع synced=false،
  /// وFirestore نفسه بيكمل الكتابة لما الاتصال يرجع.
  Future<UserModel> _pushUser(UserModel model) async {
    try {
      await _doc(model.uid)
          .set(model.toFirestoreMap())
          .timeout(AppConstants.firestoreTimeout);
      return model.copyWith(synced: true);
    } on TimeoutException {
      return model;
    } on FirebaseException {
      return model;
    }
  }
}
