import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:notes/presentation/bloc/auth/auth_event.dart';
import 'package:notes/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupDI();

  getIt<AuthBloc>().add(AuthCheckRequested());

  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<AuthBloc>(),
      child: MaterialApp.router(
        routerConfig: createRouter(),
      ),
    );
  }
}
