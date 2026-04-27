import 'dart:typed_data';

import 'package:drivio/features/authentication/presentation/view/widget/invalid_photo_preview.dart';
import 'package:flutter/material.dart';

class SelectedPhotoPreview extends StatelessWidget {
  const SelectedPhotoPreview({super.key, required this.imageBytes});

  final Uint8List imageBytes;

  @override
  Widget build(BuildContext context) {
    return Image.memory(
      imageBytes,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const InvalidPhotoPreview();
      },
    );
  }
}
