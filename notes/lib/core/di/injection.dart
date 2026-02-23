import 'package:get_it/get_it.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/data/datasource/drift_notes_local_datasource.dart';
import 'package:notes/data/datasource/notes_local_datasource.dart';
import 'package:notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes/data/datasource/supabase_auth_datasource.dart';
import 'package:notes/data/repositories/supabase_auth_repository.dart';
import 'package:notes/data/repositories/sync_notes_repository.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/presentation/bloc/auth/auth_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDI() async {
  await Supabase.initialize(
    url: 'https://ithsfqfcoejjtexxadzt.supabase.co',
    anonKey: 'sb_publishable_Dr4lzrjWbxAxapecJ6NiOA_4XuneAGh',
  );

  final db = AppDatabase();
  getIt.registerSingleton<AppDatabase>(db);

  getIt.registerSingleton<NotesRemoteDataSource>(NotesRemoteDataSource());
  getIt.registerSingleton<NotesLocalDataSource>(
    DriftNotesLocalDataSource(getIt<AppDatabase>()),
  );
  getIt.registerSingleton<NoteRepository>(
    SyncNotesRepository(
      getIt<NotesLocalDataSource>(),
      getIt<NotesRemoteDataSource>(),
    ),
  );

  getIt.registerSingleton<SupabaseAuthDatasource>(
    SupabaseAuthDatasource(Supabase.instance.client),
  );
  getIt.registerSingleton<AuthRepository>(
    SupabaseAuthRepository(getIt<SupabaseAuthDatasource>()),
  );

  getIt.registerLazySingleton<AuthBloc>(
    () => AuthBloc(getIt<AuthRepository>()),
  );
}
