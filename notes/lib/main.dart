import 'package:flutter/material.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await setupDI();
  
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: createRouter(),
    );
  }
}
