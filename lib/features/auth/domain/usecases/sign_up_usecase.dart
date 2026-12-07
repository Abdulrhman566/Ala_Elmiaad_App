import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUpParams extends Equatable {
  const SignUpParams({
    required this.name,
    required this.email,
    required this.password,
    required this.languageCode,
  });

  final String name;
  final String email;
  final String password;
  final String languageCode;

  @override
  List<Object?> get props => [name, email, password, languageCode];
}

@lazySingleton
class SignUpUseCase implements UseCase<UserEntity, SignUpParams> {
  SignUpUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Result<UserEntity>> call(SignUpParams params) => _repository.signUp(
        name: params.name.trim(),
        email: params.email.trim(),
        password: params.password,
        languageCode: params.languageCode,
      );
}
