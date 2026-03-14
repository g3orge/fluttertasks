import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:permission_handler/permission_handler.dart';

class CameraImageDatasource {
  final ImagePicker _picker = ImagePicker();

  Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<bool> requestPhotosPermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.photos.request();
      return status.isGranted;
    }
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return requestPhotosPermission();
  }

  Future<String?> pickFromCamera() async {
    final granted = await requestCameraPermission();
    if (!granted) {
      return null;
    }

    final xFile = await _picker.pickImage(source: ImageSource.camera);
    if (xFile == null) {
      return null;
    }

    return await _saveToAppDirectory(xFile.path);
  }

  Future<String?> pickFromGallery() async {
    final granted = await requestPhotosPermission() || await requestStoragePermission();
    if (!granted) {
      return null;
    }

    final xFile = await _picker.pickImage(source: ImageSource.gallery);
    if (xFile == null) {
      return null;
    }

    return await _saveToAppDirectory(xFile.path);
  }

  Future<String> _saveToAppDirectory(String sourcePath) async {
    final dir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory(p.join(dir.path, 'note_images'));
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }
    final name = 'img_${DateTime.now().millisecondsSinceEpoch}${p.extension(sourcePath)}';
    final destPath = p.join(imagesDir.path, name);
    await File(sourcePath).copy(destPath);
    
    return destPath;
  }
}
