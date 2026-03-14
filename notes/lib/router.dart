import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notes/core/di/injection.dart';
import 'package:notes/core/router_refresh.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:notes/presentation/bloc/auth/auth_state.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_bloc.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_list/note_list_bloc.dart';
import 'package:notes/presentation/bloc/note_list/note_list_event.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/domain/use_cases/attach_image_to_note_use_case.dart';
import 'package:notes/domain/use_cases/share_note_use_case.dart';
import 'package:notes/presentation/screens/login_page.dart';
import 'package:notes/presentation/screens/note_detail_screen.dart';
import 'package:notes/presentation/screens/note_list_screen.dart';
import 'package:notes/presentation/screens/register_page.dart';

GoRouter createRouter() {
  final authBloc = getIt<AuthBloc>();

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (BuildContext context, GoRouterState state) {
      final authState = authBloc.state;
      final isAuthenticated = authState is AuthAuthenticated;
      final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!isAuthenticated && !isAuthRoute) {
        return '/login';
      }
      if (isAuthenticated && isAuthRoute) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) {
          return BlocProvider<NoteListBloc>(
            create: (context) =>
                NoteListBloc(getIt<NoteRepository>())..add(LoadNoteListEvent()),
            child: const NotesListScreen(),
          );
        },
      ),
      GoRoute(
        path: '/note/:id',
        builder: (context, state) {
          final String id = state.pathParameters['id']!;
          return BlocProvider<NoteDetailBloc>(
            create: (context) =>
                NoteDetailBloc(
                  getIt<NoteRepository>(),
                  getIt<AttachImageToNoteUseCase>(),
                  getIt<ShareNoteUseCase>(),
                )..add(LoadNoteDetailEvent(id)),
            child: const NoteDetailScreen(),
          );
        },
      ),
      GoRoute(
        path: '/create',
        builder: (context, state) {
          return BlocProvider<NoteDetailBloc>(
            create: (context) => NoteDetailBloc(
              getIt<NoteRepository>(),
              getIt<AttachImageToNoteUseCase>(),
              getIt<ShareNoteUseCase>(),
            ),
            child: const NoteDetailScreen(),
          );
        },
      ),
    ],
  );
}
