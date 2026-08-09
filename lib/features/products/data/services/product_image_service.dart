import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

@lazySingleton
class ProductImageService {
  const ProductImageService(this._uuid);

  final Uuid _uuid;

  Future<String> saveImage(String sourcePath) async {
    final source = File(sourcePath);

    if (!await source.exists()) {
      throw Exception('ملف الصورة غير موجود');
    }

    final documents = await getApplicationDocumentsDirectory();
    final folder = Directory(
      p.join(documents.path, 'product_images'),
    );

    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }

    final extension = p.extension(sourcePath).isEmpty
        ? '.jpg'
        : p.extension(sourcePath);

    final filename = '${_uuid.v4()}$extension';
    final destination = p.join(folder.path, filename);

    await source.copy(destination);

    return destination;
  }

  Future<void> deleteImage(String? imagePath) async {
    if (imagePath == null || imagePath.trim().isEmpty) return;

    final file = File(imagePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
