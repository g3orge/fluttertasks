import 'package:drift/drift.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/domain/entities/note.dart' as domain;
import 'package:notes/domain/repositories/note_repository.dart';

class DriftNoteRepository implements NoteRepository {
  final AppDatabase db;
  bool _isInitialized = false;

  DriftNoteRepository(this.db);

  Future<void> _initializeWithDefaultNotes() async {
    if (_isInitialized) return;
    _isInitialized = true;

    final notes = await db.getAllNotes();
    if (notes.isEmpty) {
      await db.insertNote(NotesCompanion(
        id: Value('1'),
        title: Value('It\'s unbelievable...'),
        body: Value('He grew by 5 1111111111111111111111111111111111111'),
      ));
      await db.insertNote(NotesCompanion(
        id: Value('2'),
        title: Value('This is incredible...'),
        body: Value('He grew by 10 2222222222222222222222222222222222222'),
      ));
      await db.insertNote(NotesCompanion(
        id: Value('3'),
        title: Value('This can\'t be...'),
        body: Value('He grew by 15 333333333333333333333333333333333333333333'),
      ));
    }
  }

  @override
  Future<List<domain.Note>> getAll() async {
    await _initializeWithDefaultNotes();
    final notes = await db.getAllNotes();
    return notes.map((n) => domain.Note(
      id: n.id,
      title: n.title,
      body: n.body,
    )).toList();
  }

  @override
  Future<domain.Note?> getById(String id) async {
    final note = await db.getNoteById(id);
    if (note == null) return null;
    return domain.Note(
      id: note.id,
      title: note.title,
      body: note.body,
    );
  }

  @override
  Future<void> create(domain.Note note) async {
    await db.insertNote(NotesCompanion(
      id: Value(note.id),
      title: Value(note.title),
      body: Value(note.body),
    ));
  }

  @override
  Future<void> update(domain.Note note) async {
    await db.updateNote(Note(
      id: note.id,
      title: note.title,
      body: note.body,
    ));
  }

  @override
  Future<void> delete(String id) async {
    await db.deleteNoteById(id);
  }
}
