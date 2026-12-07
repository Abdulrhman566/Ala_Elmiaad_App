import 'package:injectable/injectable.dart';

import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class WatchCurrentUserUseCase implements StreamUseCase<UserEntity?, NoParams> {
  WatchCurrentUserUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Stream<UserEntity?> call(NoParams params) => _repository.watchCurrentUser();
}
