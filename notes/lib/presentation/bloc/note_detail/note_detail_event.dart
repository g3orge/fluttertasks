import 'package:notes/domain/entities/note.dart';

abstract class NoteDetailEvents {}

class LoadNoteDetailEvent extends NoteDetailEvents {
  final String id;
  LoadNoteDetailEvent(this.id);
}

class SaveNoteDetailEvent extends NoteDetailEvents {
  final Note note;
  SaveNoteDetailEvent(this.note);
}

class CreateNoteDetailEvent extends NoteDetailEvents {
  final Note note;
  CreateNoteDetailEvent(this.note);
}
