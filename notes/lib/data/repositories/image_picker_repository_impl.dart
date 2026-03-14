import 'package:notes/data/datasource/camera_image_datasource.dart';
import 'package:notes/domain/repositories/image_picker_repository.dart';

class ImagePickerRepositoryImpl implements ImagePickerRepository {
  final CameraImageDatasource datasource;

  ImagePickerRepositoryImpl(this.datasource);

  @override
  Future<String?> pickFromCamera() => datasource.pickFromCamera();

  @override
  Future<String?> pickFromGallery() => datasource.pickFromGallery();
}
