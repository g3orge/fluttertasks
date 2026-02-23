import 'package:drift/drift.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/domain/entities/note.dart' as domain;
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DriftNoteRepository implements NoteRepository {
  final AppDatabase db;
  bool _isInitialized = false;
  final SupabaseClient _supabase = Supabase.instance.client;

  DriftNoteRepository(this.db);

  String? get _userId => _supabase.auth.currentUser?.id;

  Future<void> _initializeWithDefaultNotes() async {
    if (_isInitialized) {
      return;
    }

    _isInitialized = true;
    final uid = _userId;
    if (uid == null) {
      return;
    }

    final notes = await db.getAllNotesForUser(uid);
    if (notes.isEmpty) {
      final now = DateTime.now();
      await db.insertNote(NotesCompanion(
        id: Value('1'),
        title: Value('It\'s unbelievable...'),
        body: Value('testline 1111111111111111111111111111111111111111111111111111111111111111111'),
        userId: Value(uid),
        updatedAt: Value(now),
      ));
      await db.insertNote(NotesCompanion(
        id: Value('2'),
        title: Value('This is incredible...'),
        body: Value('testline 22222222222222222222222222222222222222222222222222222222222222222222'),
        userId: Value(uid),
        updatedAt: Value(now),
      ));
      await db.insertNote(NotesCompanion(
        id: Value('3'),
        title: Value('This can\'t be...'),
        body: Value('testline 33333333333333333333333333333333333333333333333333333333333333333333'),
        userId: Value(uid),
        updatedAt: Value(now),
      ));
    }
  }

  @override
  Future<List<domain.Note>> getAll() async {
    await _initializeWithDefaultNotes();
    final uid = _userId;
    if (uid == null) {
      return [];
    }

    final notes = await db.getAllNotesForUser(uid);
    return notes.map((n) => domain.Note(
      id: n.id,
      title: n.title,
      body: n.body,
      updatedAt: n.updatedAt,
    )).toList();
  }

  @override
  Future<domain.Note?> getById(String id) async {
    final uid = _userId;
    if (uid == null) {
      return null;
    }
    final note = await db.getNoteById(id, uid);
    if (note == null) {
      return null;
    }
    return domain.Note(
      id: note.id,
      title: note.title,
      body: note.body,
      updatedAt: note.updatedAt,
    );
  }

  @override
  Future<void> create(domain.Note note) async {
    final uid = _userId;
    if (uid == null) {
      return;
    }

    await db.insertNote(NotesCompanion(
      id: Value(note.id),
      title: Value(note.title),
      body: Value(note.body),
      userId: Value(uid),
      updatedAt: Value(note.updatedAt),
    ));
  }

  @override
  Future<void> update(domain.Note note) async {
    final uid = _userId;
    if (uid == null) {
      return;
    }
    await db.updateNote(Note(
      id: note.id,
      title: note.title,
      body: note.body,
      userId: uid,
      updatedAt: note.updatedAt,
    ));
  }

  @override
  Future<void> delete(String id) async {
    final uid = _userId;
     if (uid == null) {
      return;
    }
    await db.deleteNoteById(id, uid);
  }

  @override
  Future<void> refreshFromRemote() async {}
}
