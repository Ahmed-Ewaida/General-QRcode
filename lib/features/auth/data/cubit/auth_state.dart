part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthSuccess extends AuthState {
  final bool status;

  AuthSuccess({required this.status});
}

final class AuthFalier extends AuthState {
  final String message;

  AuthFalier({required this.message});
}
