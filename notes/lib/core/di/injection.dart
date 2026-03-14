import 'package:get_it/get_it.dart';
import 'package:notes/data/datasource/camera_image_datasource.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/data/datasource/drift_notes_local_datasource.dart';
import 'package:notes/data/datasource/notes_local_datasource.dart';
import 'package:notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes/data/datasource/supabase_auth_datasource.dart';
import 'package:notes/data/datasource/share_datasource.dart';
import 'package:notes/data/repositories/image_picker_repository_impl.dart';
import 'package:notes/data/repositories/share_repository_impl.dart';
import 'package:notes/data/repositories/supabase_auth_repository.dart';
import 'package:notes/data/repositories/sync_notes_repository.dart';
import 'package:notes/domain/repositories/image_picker_repository.dart';
import 'package:notes/domain/repositories/share_repository.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/domain/use_cases/attach_image_to_note_use_case.dart';
import 'package:notes/domain/use_cases/share_note_use_case.dart';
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

  getIt.registerSingleton<CameraImageDatasource>(CameraImageDatasource());
  getIt.registerSingleton<ImagePickerRepository>(
    ImagePickerRepositoryImpl(getIt<CameraImageDatasource>()),
  );
  getIt.registerSingleton<AttachImageToNoteUseCase>(
    AttachImageToNoteUseCase(
      getIt<ImagePickerRepository>(),
      getIt<NoteRepository>(),
    ),
  );

  getIt.registerSingleton<ShareDatasource>(ShareDatasource());
  getIt.registerSingleton<ShareRepository>(
    ShareRepositoryImpl(getIt<ShareDatasource>()),
  );
  getIt.registerSingleton<ShareNoteUseCase>(
    ShareNoteUseCase(getIt<ShareRepository>()),
  );

  getIt.registerLazySingleton<AuthBloc>(
    () => AuthBloc(getIt<AuthRepository>()),
  );
}
