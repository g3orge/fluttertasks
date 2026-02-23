import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:notes/presentation/bloc/auth/auth_event.dart';
import 'package:notes/presentation/bloc/register/register_bloc.dart';
import 'package:notes/presentation/bloc/register/register_event.dart';
import 'package:notes/presentation/bloc/register/register_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailCntrl = TextEditingController();
  final _passCntrl = TextEditingController();
  final _confirmPassCntrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterBloc(getIt<AuthRepository>()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Регистрация'),
          backgroundColor: Colors.yellow,
        ),
        body: BlocListener<RegisterBloc, RegisterState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              context.read<AuthBloc>().add(AuthLoggedIn(state.user));
            }
            if (state is RegisterFailure) {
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
              TextField(
                controller: _confirmPassCntrl,
                decoration: const InputDecoration(labelText: 'Confirm Password'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              BlocBuilder<RegisterBloc, RegisterState>(
                builder: (context, state) {
                  if (state is RegisterLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ElevatedButton(
                    onPressed: () {
                      final password = _passCntrl.text;
                      final conf = _confirmPassCntrl.text;
                      if (password != conf) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Пароли не совпадают'),
                          ),
                        );
                        return;
                      }
                      context.read<RegisterBloc>().add(
                            RegisterSubmitted(_emailCntrl.text, password),
                          );
                    },
                    child: const Text('Sign Up'),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Уже есть аккаунт? '),
                  TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Войти'),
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
