import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:notes/presentation/bloc/auth/auth_event.dart';
import 'package:notes/presentation/bloc/login/login_bloc.dart';
import 'package:notes/presentation/bloc/login/login_event.dart';
import 'package:notes/presentation/bloc/login/login_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCntrl = TextEditingController();
  final _passCntrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(getIt<AuthRepository>()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Sign in'),
          backgroundColor: Colors.yellow,
        ),
        body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              context.read<AuthBloc>().add(AuthLoggedIn(state.user));
            }
            if (state is LoginFailure) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error)),
                );
              }
            }
          },
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              TextField(
                controller: _emailCntrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: _passCntrl,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              BlocBuilder<LoginBloc, LoginState>(
                builder: (context, state) {
                  if (state is LoginLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ElevatedButton(
                    onPressed: () {
                      context.read<LoginBloc>().add(
                            LoginSubmitted(_emailCntrl.text, _passCntrl.text),
                          );
                    },
                    child: const Text('Login'),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Нет аккаунта? '),
                  TextButton(
                    onPressed: () => context.go('/register'),
                    child: const Text('Зарегистрироваться'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
