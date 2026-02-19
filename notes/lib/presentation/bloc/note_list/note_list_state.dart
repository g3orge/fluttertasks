import 'package:notes/domain/entities/note.dart';

abstract class NoteListState {}

class NoteListLoaded extends NoteListState {
  final List<Note> notes;
  NoteListLoaded(this.notes);
}
