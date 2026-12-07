import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class UpdateLanguageParams extends Equatable {
  const UpdateLanguageParams({required this.uid, required this.languageCode});

  final String uid;
  final String languageCode;

  @override
  List<Object?> get props => [uid, languageCode];
}

@lazySingleton
class UpdateLanguageUseCase implements UseCase<void, UpdateLanguageParams> {
  UpdateLanguageUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Result<void>> call(UpdateLanguageParams params) =>
      _repository.updateLanguage(
        uid: params.uid,
        languageCode: params.languageCode,
      );
}
