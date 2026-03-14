import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'drift_db.g.dart';

class Notes extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get userId => text()();
  TextColumn get imagePath => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Notes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: _onUpgrade,
  );

  Future<void> _onUpgrade(Migrator m, int from, int to) async {
    if (from < 2) {
      await customStatement(
        'ALTER TABLE notes ADD COLUMN updated_at INTEGER NOT NULL DEFAULT 0',
      );
    }
    if (from < 3) {
      await customStatement(
        "ALTER TABLE notes ADD COLUMN user_id TEXT NOT NULL DEFAULT ''",
      );
    }
    if (from < 4) {
      await customStatement(
        'ALTER TABLE notes ADD COLUMN image_path TEXT',
      );
    }
  }

  Future<List<Note>> getAllNotesForUser(String userId) =>
      (select(notes)..where((n) => n.userId.equals(userId))).get();

  Future<Note?> getNoteById(String id, String userId) async {
    final query = select(notes)..where((n) => n.id.equals(id) & n.userId.equals(userId));
    final results = await query.get();
    
    return results.isEmpty ? null : results.first;
  }

  Future<int> insertNote(NotesCompanion note) => into(notes).insert(note);

  Future<int> deleteAllForUser(String userId) => (delete(notes)..where((n) => n.userId.equals(userId))).go();
  
  Future<bool> updateNote(Note note) => update(notes).replace(note);
  
  Future<int> deleteNoteById(String id, String userId) {
    return (delete(notes)..where((n) => n.id.equals(id) & n.userId.equals(userId))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'notes.sqlite'));
    return NativeDatabase(file);
  });
}