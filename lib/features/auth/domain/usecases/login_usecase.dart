import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginParams extends Equatable {
  const LoginParams({
    required this.email,
    required this.password,
    required this.fallbackLanguageCode,
  });

  final String email;
  final String password;
  final String fallbackLanguageCode;

  @override
  List<Object?> get props => [email, password, fallbackLanguageCode];
}

@lazySingleton
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  LoginUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Result<UserEntity>> call(LoginParams params) => _repository.login(
        email: params.email.trim(),
        password: params.password,
        fallbackLanguageCode: params.fallbackLanguageCode,
      );
}
