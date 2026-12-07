import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../domain/usecases/update_language_usecase.dart';
import '../../domain/usecases/watch_current_user_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
    this._signUp,
    this._login,
    this._logout,
    this._watchCurrentUser,
    this._updateLanguage,
  ) : super(const AuthInitial()) {
    on<AuthStarted>(_onStarted);
    on<SignUpRequested>(_onSignUp);
    on<LoginRequested>(_onLogin);
    on<LogoutRequested>(_onLogout);
    on<UpdateLanguageRequested>(_onUpdateLanguage);
  }

  final SignUpUseCase _signUp;
  final LoginUseCase _login;
  final LogoutUseCase _logout;
  final WatchCurrentUserUseCase _watchCurrentUser;
  final UpdateLanguageUseCase _updateLanguage;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) {
    return emit.forEach<UserEntity?>(
      _watchCurrentUser(const NoParams()),
      onData: (user) {
        if (user == null) return const AuthUnauthenticated();
        // أثناء تسجيل الدخول/إنشاء الحساب بنستنى النتيجة الكاملة من الـ use case.
        if (state is AuthLoading) return state;
        return AuthAuthenticated(user);
      },
      onError: (error, _) => AuthError(mapExceptionToFailure(error).key),
    );
  }

  Future<void> _onSignUp(
    SignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _signUp(
      SignUpParams(
        name: event.name,
        email: event.email,
        password: event.password,
        languageCode: event.languageCode,
      ),
    );
    switch (result) {
      case Ok<UserEntity>(:final value):
        emit(AuthAuthenticated(value));
      case Err<UserEntity>(:final failure):
        emit(AuthError(failure.key));
    }
  }

  Future<void> _onLogin(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _login(
      LoginParams(
        email: event.email,
        password: event.password,
        fallbackLanguageCode: event.languageCode,
      ),
    );
    switch (result) {
      case Ok<UserEntity>(:final value):
        emit(AuthAuthenticated(value));
      case Err<UserEntity>(:final failure):
        emit(AuthError(failure.key));
    }
  }

  Future<void> _onLogout(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _logout(const NoParams());
    if (result case Err<void>(:final failure)) {
      emit(AuthError(failure.key));
    }
    // النجاح: الـ stream بيطلّع null فتتحول الحالة لـ Unauthenticated.
  }

  Future<void> _onUpdateLanguage(
    UpdateLanguageRequested event,
    Emitter<AuthState> emit,
  ) async {
    final current = state;
    if (current is! AuthAuthenticated) return;
    emit(AuthAuthenticated(current.user.copyWith(languageCode: event.languageCode)));
    // لو فشلت المزامنة، اللغة المحلية تفضل شغالة وبتتبعت في المرة الجاية.
    await _updateLanguage(
      UpdateLanguageParams(
        uid: current.user.uid,
        languageCode: event.languageCode,
      ),
    );
  }
}
