import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/repository/note_repository.dart';
import 'package:notes/router.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    final NoteRepository repository = NoteRepository();

    return RepositoryProvider<NoteRepository>.value(
      value: repository,
      child: MaterialApp.router(
        routerConfig: createRouter(repository),
      ),
    );
  }
}
