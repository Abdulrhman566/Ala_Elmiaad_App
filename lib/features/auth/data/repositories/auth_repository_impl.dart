import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

/// Local-first: الكاش في Hive هو المرجع على الجهاز، وFirestore بيتزامن معاه.
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._local);

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  Stream<UserEntity?> watchCurrentUser() {
    return _remote.authStateChanges().asyncMap<UserEntity?>((user) async {
      if (user == null) {
        await _local.clear();
        return null;
      }
      final cached = _local.getCachedUser();
      if (cached != null && cached.uid == user.uid) return cached;

      final email = user.email ?? '';
      return UserModel(
        uid: user.uid,
        email: email,
        name: user.displayName ?? email.split('@').first,
        languageCode: AppConstants.defaultLanguageCode,
        createdAt: user.metadata.creationTime ?? DateTime.now(),
      );
    });
  }

  @override
  Future<Result<UserEntity>> signUp({
    required String name,
    required String email,
    required String password,
    required String languageCode,
  }) async {
    try {
      final model = await _remote.signUp(
        name: name,
        email: email,
        password: password,
        languageCode: languageCode,
      );
      await _local.cacheUser(model);
      return Ok<UserEntity>(model);
    } catch (e) {
      return Err<UserEntity>(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
    required String fallbackLanguageCode,
  }) async {
    try {
      final model = await _remote.login(
        email: email,
        password: password,
        fallbackLanguageCode: fallbackLanguageCode,
      );
      await _local.cacheUser(model);
      return Ok<UserEntity>(model);
    } catch (e) {
      return Err<UserEntity>(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _remote.logout();
      await _local.clear();
      return const Ok<void>(null);
    } catch (e) {
      return Err<void>(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Result<void>> updateLanguage({
    required String uid,
    required String languageCode,
  }) async {
    try {
      final cached = _local.getCachedUser();
      if (cached != null && cached.uid == uid) {
        await _local.cacheUser(
          cached.copyWith(languageCode: languageCode, synced: false),
        );
      }
      final acknowledged = await _remote.updateLanguage(uid, languageCode);
      final latest = _local.getCachedUser();
      if (acknowledged && latest != null && latest.uid == uid) {
        await _local.cacheUser(latest.copyWith(synced: true));
      }
      return const Ok<void>(null);
    } catch (e) {
      return Err<void>(mapExceptionToFailure(e));
    }
  }
}
