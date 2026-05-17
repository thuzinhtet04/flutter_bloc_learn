part of 'auth_bloc.dart';

@immutable
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoginRequest extends AuthState {
  const AuthLoginRequest();
}

final class AuthChecking extends AuthState {
  const AuthChecking();
}

final class AuthSuccess extends AuthState {
  const AuthSuccess(this.email);

  final String email;
}

final class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;
}
