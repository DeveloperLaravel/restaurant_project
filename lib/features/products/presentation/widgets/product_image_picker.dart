import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProductImagePicker extends StatelessWidget {
  const ProductImagePicker({
    required this.imagePath,
    required this.onChanged,
    super.key,
  });

  final String? imagePath;
  final ValueChanged<String?> onChanged;

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1200,
    );

    if (image != null) {
      onChanged(image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final path = imagePath?.trim();
    final hasImage = path != null &&
        path.isNotEmpty &&
        File(path).existsSync();

    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: _pickImage,
          child: Container(
            width: 150,
            height: 150,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest,
            ),
            child: hasImage
                ? Image.file(
                    File(path),
                    fit: BoxFit.cover,
                  )
                : const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_photo_alternate_outlined, size: 42),
                      SizedBox(height: 8),
                      Text('إضافة صورة'),
                    ],
                  ),
          ),
        ),
        if (hasImage)
          TextButton.icon(
            onPressed: () => onChanged(null),
            icon: const Icon(Icons.delete_outline),
            label: const Text('إزالة الصورة'),
          ),
      ],
    );
  }
}
