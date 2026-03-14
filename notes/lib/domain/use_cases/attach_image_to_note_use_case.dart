import 'package:notes/domain/entities/note.dart';
import 'package:notes/domain/repositories/image_picker_repository.dart';
import 'package:notes/domain/repositories/note_repository.dart';

class AttachImageResult {
  final Note? updatedNote;
  final String? imagePath;

  AttachImageResult({this.updatedNote, this.imagePath});
}

class AttachImageToNoteUseCase {
  final ImagePickerRepository imagePickerRepository;
  final NoteRepository noteRepository;

  AttachImageToNoteUseCase(this.imagePickerRepository, this.noteRepository);

  Future<AttachImageResult> call(Note? note, bool fromCamera) async {
    final path = fromCamera ? await imagePickerRepository.pickFromCamera() : await imagePickerRepository.pickFromGallery();

    if (path == null) {
      return AttachImageResult(updatedNote: note, imagePath: null);
    }

    if (note != null && note.id.isNotEmpty) {
      final updated = note.copyWith(imagePath: path);
      await noteRepository.update(updated);

      return AttachImageResult(updatedNote: updated, imagePath: path);
    }

    return AttachImageResult(updatedNote: null, imagePath: path);
  }
}
