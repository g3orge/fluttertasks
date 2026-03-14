import 'package:drift/drift.dart';
import 'package:notes/data/datasource/drift_db.dart';
import 'package:notes/domain/entities/note.dart' as domain;
import 'package:notes/data/datasource/notes_local_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DriftNotesLocalDataSource implements NotesLocalDataSource {
  final AppDatabase db;
  final SupabaseClient _supabase = Supabase.instance.client;

  DriftNotesLocalDataSource(this.db);

  String? get _userId => _supabase.auth.currentUser?.id;

  @override
  Future<List<domain.Note>> getAll() async {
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
      imagePath: n.imagePath,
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
      imagePath: note.imagePath,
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
      imagePath: Value(note.imagePath),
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
      imagePath: note.imagePath,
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
  Future<void> clearAll() async {
    final uid = _userId;
    if (uid == null) {
      return;
    }
    
    await db.deleteAllForUser(uid);
  }
}
