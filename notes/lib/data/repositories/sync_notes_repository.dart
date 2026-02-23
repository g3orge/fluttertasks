import 'package:notes/data/datasource/notes_local_datasource.dart';
import 'package:notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes/domain/entities/note.dart';
import 'package:notes/domain/repositories/note_repository.dart';

class SyncNotesRepository implements NoteRepository {
  final NotesLocalDataSource local;
  final NotesRemoteDataSource remote;

  SyncNotesRepository(this.local, this.remote);

  @override
  Future<List<Note>> getAll() async {
    return local.getAll();
  }

  @override
  Future<Note?> getById(String id) async {
    return local.getById(id);
  }

  @override
  Future<void> refreshFromRemote() async {
    try {
      final remoteNotes = await remote.getAll();
      final remoteMap = <String, Note>{};
      for(final n in remoteNotes) {
        remoteMap[n.id] = n;
      }

      final localNotes = await local.getAll();

      for (final localNote in localNotes) {
        final remoteNote = remoteMap[localNote.id];
        if (remoteNote == null) {
          await remote.create(localNote);
        } else if (localNote.updatedAt.isAfter(remoteNote.updatedAt)) {
          await remote.update(localNote.copyWith(updatedAt: DateTime.now()));
        }
      }

      final mergedNotes = await remote.getAll();
      await local.clearAll();
      for (final note in mergedNotes) {
        await local.create(note);
      }
    } catch (e) {
      print("error in synchronizing notes: $e");
      rethrow;
    }
  }

  @override
  Future<void> create(Note note) async {
    try {
      await remote.create(note);
      await local.create(note);
    } catch (_) {
      await local.create(note);
    }
  }

  @override
  Future<void> update(Note note) async {
    final withTimestamp = note.copyWith(updatedAt: DateTime.now());
    try {
      await remote.update(withTimestamp);
      await local.update(withTimestamp);
    } catch (_) {
      await local.update(withTimestamp);
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await remote.delete(id);
      await local.delete(id);
    } catch (_) {
      await local.delete(id);
    }
  }
}
