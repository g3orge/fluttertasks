abstract class NoteListEvents {}

class LoadNoteListEvent extends NoteListEvents {}

class DeleteNoteListEvent extends NoteListEvents {
  final String id;
  DeleteNoteListEvent(this.id);
}
