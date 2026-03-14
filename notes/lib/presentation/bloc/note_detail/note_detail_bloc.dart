import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes/domain/entities/note.dart';
import 'package:notes/domain/repositories/note_repository.dart';
import 'package:notes/domain/use_cases/attach_image_to_note_use_case.dart';
import 'package:notes/domain/use_cases/share_note_use_case.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_event.dart';
import 'package:notes/presentation/bloc/note_detail/note_detail_state.dart';

class NoteDetailBloc extends Bloc<NoteDetailEvents, NoteDetailStates> {
  final NoteRepository repo;
  final AttachImageToNoteUseCase attachImageToNoteUseCase;
  final ShareNoteUseCase shareNoteUseCase;

  NoteDetailBloc(this.repo, this.attachImageToNoteUseCase, this.shareNoteUseCase) : super(NoteDetailInitial()) {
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

    on<AttachImageFromCameraRequested>((event, emit) async {
      final state = this.state;
      final note = state is NoteDetailLoaded ? state.note : null;
      final result = await attachImageToNoteUseCase(note, true);
      if (result.updatedNote != null) {
        emit(NoteDetailLoaded(result.updatedNote!));
      } else if (result.imagePath != null && state is NoteDetailInitial) {
        emit(NoteDetailInitial(imagePath: result.imagePath));
      }
    });

    on<AttachImageFromGalleryRequested>((event, emit) async {
      final state = this.state;
      final note = state is NoteDetailLoaded ? state.note : null;
      final result = await attachImageToNoteUseCase(note, false);
      if (result.updatedNote != null) {
        emit(NoteDetailLoaded(result.updatedNote!));
      } else if (result.imagePath != null && state is NoteDetailInitial) {
        emit(NoteDetailInitial(imagePath: result.imagePath));
      }
    });

    on<ShareNoteRequested>((event, emit) async {
      String? text = event.draftText;
      if (text == null) {
        final state = this.state;
        if (state is NoteDetailLoaded) {
          text = '${state.note.title}\n${state.note.body}';
        }
      }
      if (text != null && text.trim().isNotEmpty) {
        await shareNoteUseCase(text);
      }
    });
  }
}
