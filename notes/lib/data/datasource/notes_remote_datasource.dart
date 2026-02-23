import 'package:notes/domain/entities/note.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotesRemoteDataSource {
  final SupabaseClient _client = Supabase.instance.client;

  static const String _table = 'notes';

  String get _userId {
    final id = _client.auth.currentUser?.id;
    if (id == null) {
      throw Exception('Пользователь не авторизован');
    }
    return id;
  }

  Future<List<Note>> getAll() async {
    final res = await _client.from(_table).select().eq('user_id', _userId);
    return res.map((e) => _rowToNote(e)).toList();
  }

  Future<Note?> getById(String id) async {
    final res = await _client.from(_table).select().eq('id', id).eq('user_id', _userId).maybeSingle();
    if (res == null) {
      return null;
    }
    return _rowToNote(res);
  }

  Future<void> create(Note note) async {
    await _client.from(_table).insert({
      'id': note.id,
      'title': note.title,
      'note_text': note.body,
      'user_id': _userId,
      'updated_at': note.updatedAt.toIso8601String(),
    });
  }

  Future<void> update(Note note) async {
    await _client.from(_table).update({
      'title': note.title,
      'note_text': note.body,
      'updated_at': note.updatedAt.toIso8601String(),
    }).eq('id', note.id).eq('user_id', _userId);
  }

  Future<void> delete(String id) async {
    await _client.from(_table).delete().eq('id', id).eq('user_id', _userId);
  }

  Note _rowToNote(Map<String, dynamic> row) {
    final updatedAtStr = row['updated_at'] as String?;
    final updatedAt = updatedAtStr != null ? DateTime.tryParse(updatedAtStr) ?? DateTime.now() : DateTime.now();
    
    return Note(
      id: row['id'] as String,
      title: row['title'] as String? ?? '',
      body: row['note_text'] as String? ?? '',
      updatedAt: updatedAt,
    );
  }
}
