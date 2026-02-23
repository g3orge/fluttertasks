import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/login/login_event.dart';
import 'package:notes/presentation/bloc/login/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc(this.authRepository) : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());
      
      try {
        final user = await authRepository.signIn(event.email, event.password);
        if (user != null) {
          emit(LoginSuccess(user));
        } else {
          emit(LoginFailure('Неверный email или пароль'));
        }
      } catch (e) {
        emit(LoginFailure('Ошибка: ${e.toString()}'));
      }
    });
  }
}
