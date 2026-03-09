import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LoginReset>(_onLoginReset);
  }

  void _onLoginSubmitted(LoginSubmitted event, Emitter<LoginState> emit) {
    // Validaciones básicas
    if (event.email.isEmpty || event.password.isEmpty) {
      emit(LoginError(message: 'Por favor completa todos los campos'));
      return;
    }

    if (!event.email.contains('@')) {
      emit(LoginError(message: 'Por favor ingresa un email válido'));
      return;
    }

    // Emitimos el estado con los datos capturados
    emit(LoginSuccess(email: event.email, password: event.password));
  }

  void _onLoginReset(LoginReset event, Emitter<LoginState> emit) {
    emit(LoginInitial());
  }
}
