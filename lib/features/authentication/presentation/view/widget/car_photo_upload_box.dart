import 'dart:typed_data';

import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/features/authentication/presentation/view/widget/dashed_border_painter.dart';
import 'package:drivio/features/authentication/presentation/view/widget/selected_photo_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarPhotoUploadBox extends StatelessWidget {
  const CarPhotoUploadBox({
    super.key,
    required this.imageBytes,
    required this.onUpload,
  });

  final Uint8List? imageBytes;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 107.h,
      padding: EdgeInsets.symmetric(horizontal: 34.w, vertical: 24.h),
      decoration: BoxDecoration(
        border: Border.all(color: kPrimaryColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: InkWell(
        onTap: onUpload,
        child: CustomPaint(
          painter: DashedBorderPainter(),
          child: imageBytes == null ? buildEmptyContent() : buildImageContent(),
        ),
      ),
    );
  }

  Widget buildEmptyContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.camera_alt, color: kPrimaryColor),
        SizedBox(width: 58.w),
        CustomFilledButtom(
          onPressed: onUpload,
          text: 'Upload',
          textStyle: Styles.textStyle20.copyWith(
            color: const Color(0xFFE5E2E2),
          ),
          width: 160.w,
          high: 44,
          color: kPrimaryColor,
        ),
      ],
    );
  }

  Widget buildImageContent() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4.r),
      child: SelectedPhotoPreview(imageBytes: imageBytes!),
    );
  }
}
