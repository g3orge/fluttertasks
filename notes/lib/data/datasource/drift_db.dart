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

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Notes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<Note>> getAllNotes() => select(notes).get();
  
  Future<Note?> getNoteById(String id) async {
    final query = select(notes)..where((n) => n.id.equals(id));
    final results = await query.get();
    return results.isEmpty ? null : results.first;
  }
  
  Future<int> insertNote(NotesCompanion note) => into(notes).insert(note);
  
  Future<bool> updateNote(Note note) => update(notes).replace(note);
  
  Future<int> deleteNoteById(String id) {
    return (delete(notes)..where((n) => n.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'notes.sqlite'));
    return NativeDatabase(file);
  });
}