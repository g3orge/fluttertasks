import 'package:get_it/get_it.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/data/repositories/drift_note_repository.dart';
import 'package:notes/domain/repositories/note_repository.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDI() async {
  final db = AppDatabase();
  getIt.registerSingleton<AppDatabase>(db);

  getIt.registerSingleton<NoteRepository>(
    DriftNoteRepository(getIt<AppDatabase>()),
  );
}
