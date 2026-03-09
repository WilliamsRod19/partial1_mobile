import 'package:flutter_bloc/flutter_bloc.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(RegisterInitial()) {
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<RegisterReset>(_onRegisterReset);
  }

  void _onRegisterSubmitted(
      RegisterSubmitted event, Emitter<RegisterState> emit) {
    // Validaciones básicas
    if (event.fullName.isEmpty ||
        event.email.isEmpty ||
        event.password.isEmpty ||
        event.confirmPassword.isEmpty) {
      emit(RegisterError(message: 'Por favor completa todos los campos'));
      return;
    }

    if (!event.email.contains('@')) {
      emit(RegisterError(message: 'Por favor ingresa un email válido'));
      return;
    }

    if (event.password.length < 6) {
      emit(RegisterError(
          message: 'La contraseña debe tener al menos 6 caracteres'));
      return;
    }

    if (event.password != event.confirmPassword) {
      emit(RegisterError(message: 'Las contraseñas no coinciden'));
      return;
    }

    // Emitimos el estado con los datos capturados
    emit(RegisterSuccess(
      fullName: event.fullName,
      email: event.email,
      password: event.password,
    ));
  }

  void _onRegisterReset(RegisterReset event, Emitter<RegisterState> emit) {
    emit(RegisterInitial());
  }
}
