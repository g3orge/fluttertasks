import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/auth/auth_event.dart';
import 'package:notes/presentation/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  StreamSubscription? _authSubscription;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      final user = await authRepository.getCurrentUser();
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }

      _authSubscription = authRepository.authStateChanges.listen((user) {
        if (user != null) {
          add(AuthLoggedIn(user));
        } else {
          add(AuthLoggedOut());
        }
      });
    });

    on<AuthLoggedIn>((event, emit) {
      emit(AuthAuthenticated(event.user));
    });

    on<AuthLoggedOut>((event, emit) async {
      await authRepository.signOut();
      emit(AuthUnauthenticated());
    });
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
