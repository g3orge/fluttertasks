import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/bloc/note_detail_bloc.dart';
import 'package:notes/bloc/note_list_bloc.dart';
import 'package:notes/repository/note_repository.dart';
import 'package:notes/screens/note_detail.dart';
import 'package:notes/screens/note_list_screen.dart';

GoRouter createRouter(NoteRepository repository) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider<NoteListBloc>(
            create: (context) => NoteListBloc(repository)..add(LoadNoteListEvent()),
            child: const NotesListScreen(),
          );
        },
      ),
      GoRoute(
        path: '/note/:id',
        builder: (BuildContext context, GoRouterState state) {
          final String id = state.pathParameters['id']!;
          return BlocProvider<NoteDetailBloc>(
            create: (context) => NoteDetailBloc(repository)..add(LoadNoteDetailEvent(id)),
            child: const NoteDetailScreen(),
          );
        },
      ),
      GoRoute(
        path: '/create',
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider<NoteDetailBloc>(
            create: (context) => NoteDetailBloc(repository),
            child: const NoteDetailScreen(),
          );
        },
      ),
    ],
  );
}
