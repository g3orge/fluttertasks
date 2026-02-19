import 'package:notes/domain/entities/note.dart';

abstract class NoteDetailStates {}

class NoteDetailInitial extends NoteDetailStates {}

class NoteDetailLoaded extends NoteDetailStates {
  final Note note;
  NoteDetailLoaded(this.note);
}

class NoteDetailSaved extends NoteDetailStates {}
