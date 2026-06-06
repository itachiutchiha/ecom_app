part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitialState extends AuthState {}

class AuthSuccedState extends AuthState {
  final User user;

  AuthSuccedState({required this.user});
}

class AuthFailureState extends AuthState {
  final String error;

  AuthFailureState({required this.error});
}

class AuthLoadingState extends AuthState {}
