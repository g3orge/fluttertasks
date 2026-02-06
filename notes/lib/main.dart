import 'package:flutter/material.dart';
import 'package:notes/screens/note_list_screen.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const NotesListScreen(),
    );
  }
}