part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}
class AuthIsSecure extends AuthState {
  String isSecure ;
  AuthIsSecure(this.isSecure);

}

class AuthLoading extends AuthState {}
class AuthPasswordResetEmailSent extends AuthState {}
class AuthPasswordReseted extends AuthState {
  final UserEntity user;
  AuthPasswordReseted(this.user);
}

class AuthSuccess extends AuthState {
  final UserEntity user;
  AuthSuccess(this.user);
}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}
