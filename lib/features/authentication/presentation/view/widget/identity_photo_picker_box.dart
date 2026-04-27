import 'dart:typed_data';

import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/features/authentication/presentation/view/widget/dashed_border_painter.dart';
import 'package:drivio/features/authentication/presentation/view/widget/empty_identity_photo.dart';
import 'package:drivio/features/authentication/presentation/view/widget/selected_photo_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IdentityPhotoPickerBox extends StatelessWidget {
  const IdentityPhotoPickerBox({
    super.key,
    required this.label,
    required this.imageBytes,
    required this.onTakePhoto,
    required this.onUpload,
  });

  final String label;
  final Uint8List? imageBytes;
  final VoidCallback onTakePhoto;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomPaint(
          painter: DashedBorderPainter(),
          child: SizedBox(
            height: 88.h,
            width: double.infinity,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTakePhoto,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4.r),
                  child: imageBytes == null
                      ? EmptyIdentityPhoto(label: label)
                      : SelectedPhotoPreview(imageBytes: imageBytes!),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 22.h),
        CustomFilledButtom(
          onPressed: onUpload,
          text: 'Upload',
          textStyle: Styles.textStyle16.copyWith(
            color: const Color(0xFFE5E2E2),
            fontWeight: FontWeight.bold,
          ),
          width: 124.w,
          high: 32,
          color: kPrimaryColor,
        ),
      ],
    );
  }
}
