import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthInitial()) {
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthResetRequested>(_onAuthResetRequested);
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoginRequest());
    emit(const AuthChecking());

    await Future<void>.delayed(const Duration(seconds: 1));

    final isEmailValid = RegExp(
      r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
    ).hasMatch(event.email.trim());

    final isPasswordValid = event.password.trim().length >= 10;

    if (!isEmailValid || !isPasswordValid) {
      emit(
        const AuthError(
          'Login failed. Enter a valid email and a password with at least 6 characters.',
        ),
      );
      return;
    }

    emit(AuthSuccess(event.email.trim()));
  }

  void _onAuthResetRequested(
    AuthResetRequested event,
    Emitter<AuthState> emit,
  ) {
    emit(const AuthInitial());
  }
}
