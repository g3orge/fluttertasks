import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_bloc.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_list/note_list_bloc.dart';
import 'package:notes/presentation/bloc/note_list/note_list_event.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/presentation/screens/note_detail_screen.dart';
import 'package:notes/presentation/screens/note_list_screen.dart';

GoRouter createRouter() {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider<NoteListBloc>(
            create: (context) => NoteListBloc(getIt<NoteRepository>())..add(LoadNoteListEvent()),
            child: const NotesListScreen(),
          );
        },
      ),
      GoRoute(
        path: '/note/:id',
        builder: (BuildContext context, GoRouterState state) {
          final String id = state.pathParameters['id']!;
          return BlocProvider<NoteDetailBloc>(
            create: (context) => NoteDetailBloc(getIt<NoteRepository>())..add(LoadNoteDetailEvent(id)),
            child: const NoteDetailScreen(),
          );
        },
      ),
      GoRoute(
        path: '/create',
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider<NoteDetailBloc>(
            create: (context) => NoteDetailBloc(getIt<NoteRepository>()),
            child: const NoteDetailScreen(),
          );
        },
      ),
    ],
  );
}
