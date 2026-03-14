import 'package:notes/domain/entities/note.dart';

abstract class NoteDetailStates {}

class NoteDetailInitial extends NoteDetailStates {
  final String? imagePath;
  NoteDetailInitial({this.imagePath});
}

class NoteDetailLoaded extends NoteDetailStates {
  final Note note;
  NoteDetailLoaded(this.note);
}

class NoteDetailSaved extends NoteDetailStates {}
