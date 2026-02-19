import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/entities/note.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_state.dart';

class NoteDetailBloc extends Bloc<NoteDetailEvents, NoteDetailStates> {
  final NoteRepository repo;

  NoteDetailBloc(this.repo) : super(NoteDetailInitial()) {
    on<LoadNoteDetailEvent>((event, emit) async {
      final Note? note = await repo.getById(event.id);
      if (note != null) {
        emit(NoteDetailLoaded(note));
      }
    });

    on<SaveNoteDetailEvent>((event, emit) async {
      await repo.update(event.note);
      emit(NoteDetailSaved());
    });

    on<CreateNoteDetailEvent>((event, emit) async {
      await repo.create(event.note);
      emit(NoteDetailSaved());
    });
  }
}
