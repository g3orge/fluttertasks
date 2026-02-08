import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/note.dart';
import 'package:notes/repository/note_repository.dart';

class NoteListBloc extends Bloc<NoteListEvents, NoteListState> {
  final NoteRepository repo;
  
  NoteListBloc(this.repo) : super(NoteListLoaded([])) {



    on<LoadNoteListEvent>((event, emit) {
      final List<Note> notes = repo.getAll();
      emit(NoteListLoaded(notes));
    });

    on<DeleteNoteListEvent>((event, emit) {
      repo.delete(event.id);
      final List<Note> notes = repo.getAll();
      emit(NoteListLoaded(notes));
    });
  }
}

abstract class NoteListEvents {}

class LoadNoteListEvent extends NoteListEvents {}
class DeleteNoteListEvent extends NoteListEvents {
  final String id;
  DeleteNoteListEvent(this.id);
}

abstract class NoteListState {}

class NoteListLoaded extends NoteListState {
  final List<Note> notes;
  NoteListLoaded(this.notes);
}