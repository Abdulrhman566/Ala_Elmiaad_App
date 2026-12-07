import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';

import 'failures.dart';

/// بيحوّل أي Exception لـ [Failure] واضح.
Failure mapExceptionToFailure(Object error) {
  if (error is FirebaseAuthException) {
    switch (error.code) {
      case 'invalid-email':
        return Failure(ErrorKey.invalidEmail, error.code);
      case 'user-disabled':
        return Failure(ErrorKey.userDisabled, error.code);
      case 'user-not-found':
        return Failure(ErrorKey.userNotFound, error.code);
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return Failure(ErrorKey.wrongPassword, error.code);
      case 'email-already-in-use':
        return Failure(ErrorKey.emailInUse, error.code);
      case 'weak-password':
        return Failure(ErrorKey.weakPassword, error.code);
      case 'network-request-failed':
        return Failure(ErrorKey.network, error.code);
      case 'too-many-requests':
        return Failure(ErrorKey.tooManyRequests, error.code);
      case 'operation-not-allowed':
        return Failure(ErrorKey.operationNotAllowed, error.code);
      default:
        return Failure(ErrorKey.unknown, error.code);
    }
  }
  if (error is FirebaseException) {
    switch (error.code) {
      case 'unavailable':
        return Failure(ErrorKey.network, error.code);
      case 'permission-denied':
        return Failure(ErrorKey.permission, error.code);
      default:
        return Failure(ErrorKey.unknown, error.code);
    }
  }
  if (error is TimeoutException) {
    return const Failure(ErrorKey.network, 'timeout');
  }
  if (error is HiveError) {
    return Failure(ErrorKey.cache, error.message);
  }
  return Failure(ErrorKey.unknown, error.toString());
}
