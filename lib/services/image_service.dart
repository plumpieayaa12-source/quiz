import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickImageFromGallery() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return null;
    return await _saveFileLocally(file);
  }

  Future<String?> captureImageFromCamera() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.camera);
    if (file == null) return null;
    return await _saveFileLocally(file);
  }

  Future<String> _saveFileLocally(XFile file) async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String fileName = p.basename(file.path);
    final String newPath = p.join(appDir.path, 'medicine_photos', fileName);
    await file.saveTo(newPath);
    return newPath;
  }

  Future<void> deleteImage(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      if (kDebugMode) print('Failed to delete image: $e');
    }
  }
}
