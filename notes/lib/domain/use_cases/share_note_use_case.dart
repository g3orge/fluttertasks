import 'package:notes/domain/repositories/share_repository.dart';

class ShareNoteUseCase {
  final ShareRepository shareRepository;

  ShareNoteUseCase(this.shareRepository);

  Future<void> call(String text) async {
    if (text.trim().isEmpty) return;
    await shareRepository.shareText(text.trim());
  }
}
