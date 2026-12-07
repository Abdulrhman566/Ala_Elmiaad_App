part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// بيبدأ مراقبة المستخدم الحالي.
final class AuthStarted extends AuthEvent {
  const AuthStarted();
}

final class SignUpRequested extends AuthEvent {
  const SignUpRequested({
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

final class LoginRequested extends AuthEvent {
  const LoginRequested({
    required this.email,
    required this.password,
    required this.languageCode,
  });

  final String email;
  final String password;
  final String languageCode;

  @override
  List<Object?> get props => [email, password, languageCode];
}

final class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}

final class UpdateLanguageRequested extends AuthEvent {
  const UpdateLanguageRequested(this.languageCode);

  final String languageCode;

  @override
  List<Object?> get props => [languageCode];
}
