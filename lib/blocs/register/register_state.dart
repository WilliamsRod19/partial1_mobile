part of 'register_bloc.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final String fullName;
  final String email;
  final String password;

  RegisterSuccess({
    required this.fullName,
    required this.email,
    required this.password,
  });
}

class RegisterError extends RegisterState {
  final String message;

  RegisterError({required this.message});
}
