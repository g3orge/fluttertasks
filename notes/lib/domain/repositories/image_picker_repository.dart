abstract class ImagePickerRepository {
  Future<String?> pickFromCamera();
  Future<String?> pickFromGallery();
}
