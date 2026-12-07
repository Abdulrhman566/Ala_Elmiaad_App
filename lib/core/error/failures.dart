import 'package:equatable/equatable.dart';

/// مفاتيح الأخطاء. الواجهة بتحوّلها لنص مترجم (error_localizer.dart).
enum ErrorKey {
  invalidEmail,
  userDisabled,
  userNotFound,
  wrongPassword,
  emailInUse,
  weakPassword,
  network,
  tooManyRequests,
  permission,
  operationNotAllowed,
  cache,
  invalidOdometer,
  unknown,
}

class Failure extends Equatable {
  const Failure(this.key, [this.debugMessage]);

  final ErrorKey key;

  /// للـ debug فقط، مش بتظهر للمستخدم.
  final String? debugMessage;

  @override
  List<Object?> get props => [key, debugMessage];
}
