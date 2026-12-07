import '../../../../core/error/result.dart';
import '../entities/user_entity.dart';

abstract interface class AuthRepository {
  /// المستخدم الحالي (null لو مسجّل خروج).
  Stream<UserEntity?> watchCurrentUser();

  Future<Result<UserEntity>> signUp({
    required String name,
    required String email,
    required String password,
    required String languageCode,
  });

  Future<Result<UserEntity>> login({
    required String email,
    required String password,
    required String fallbackLanguageCode,
  });

  Future<Result<void>> logout();

  Future<Result<void>> updateLanguage({
    required String uid,
    required String languageCode,
  });
}
