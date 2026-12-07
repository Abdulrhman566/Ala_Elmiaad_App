import 'package:equatable/equatable.dart';

import '../error/result.dart';

/// Use case بيرجع Future فيه نجاح أو فشل.
abstract interface class UseCase<T, P> {
  Future<Result<T>> call(P params);
}

/// Use case بيرجع Stream (زي مراقبة المستخدم الحالي).
abstract interface class StreamUseCase<T, P> {
  Stream<T> call(P params);
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
