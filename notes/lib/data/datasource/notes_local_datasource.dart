import 'package:notes/domain/entities/note.dart';

abstract class NotesLocalDataSource {
  Future<List<Note>> getAll();
  Future<Note?> getById(String id);
  Future<void> create(Note note);
  Future<void> update(Note note);
  Future<void> delete(String id);
  Future<void> clearAll();
}
