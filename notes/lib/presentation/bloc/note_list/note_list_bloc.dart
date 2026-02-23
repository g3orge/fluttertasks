import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/entities/note.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/presentation/bloc/note_list/note_list_event.dart';
import 'package:notes/presentation/bloc/note_list/note_list_state.dart';

class NoteListBloc extends Bloc<NoteListEvents, NoteListState> {
  final NoteRepository repo;

  NoteListBloc(this.repo) : super(NoteListLoaded([])) {
    on<LoadNoteListEvent>((event, emit) async {
      var notes = await repo.getAll();
      emit(NoteListLoaded(notes));
      try {
        await repo.refreshFromRemote();
        notes = await repo.getAll();
        emit(NoteListLoaded(notes));
      } catch (e) {
        print("error in notelistbloc: $e");
      }
    });

    on<DeleteNoteListEvent>((event, emit) async {
      await repo.delete(event.id);
      final List<Note> notes = await repo.getAll();
      emit(NoteListLoaded(notes));
    });
  }
}
