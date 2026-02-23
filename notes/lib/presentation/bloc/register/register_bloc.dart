import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/register/register_event.dart';
import 'package:notes/presentation/bloc/register/register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthRepository authRepository;

  RegisterBloc(this.authRepository) : super(RegisterInitial()) {
    on<RegisterSubmitted>((event, emit) async {
      emit(RegisterLoading());
      
      try {
        final user = await authRepository.signUp(event.email, event.password);
        emit(RegisterSuccess(user));
      } catch (e) {
        emit(RegisterFailure('Ошибка регистрации: ${e.toString()}'));
      }
    });
  }
}
