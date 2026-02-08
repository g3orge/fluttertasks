import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/note.dart';
import 'package:notes/repository/note_repository.dart';

class NoteDetailBloc extends Bloc<NoteDetailEvents, NoteDetailStates> {
  final NoteRepository repo;

  NoteDetailBloc(this.repo) : super(NoteDetailInitial()) {
    on<LoadNoteDetailEvent>((event, emit) {
      final Note note = repo.getById(event.id);
      emit(NoteDetailLoaded(note));
    });

    on<SaveNoteDetailEvent>((event, emit) {
      repo.update(event.note);
      emit(NoteDetailSaved());
    });

    on<CreateNoteDetailEvent>((event, emit) {
      repo.create(event.note);
      emit(NoteDetailSaved());
    });
  }
}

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

abstract class NoteDetailStates {}

class NoteDetailSaved extends NoteDetailStates {}
class NoteDetailInitial extends NoteDetailStates {}

class NoteDetailLoaded extends NoteDetailStates {
  final Note note;
  NoteDetailLoaded(this.note);
}