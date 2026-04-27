import 'dart:typed_data';

import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/features/authentication/presentation/view/widget/dashed_border_painter.dart';
import 'package:drivio/features/authentication/presentation/view/widget/selected_photo_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarLicenseUploadCard extends StatelessWidget {
  const CarLicenseUploadCard({
    super.key,
    required this.imageBytes,
    required this.onUpload,
    required this.onTakePhoto,
  });

  final Uint8List? imageBytes;
  final VoidCallback onUpload;
  final VoidCallback onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 98.h,
      decoration: BoxDecoration(
        border: Border.all(color: kPrimaryColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upload car license',
                  style: Styles.textStyle12.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4A4A4A),
                  ),
                ),
                SizedBox(height: 16.h),
                CustomFilledButtom(
                  onPressed: onUpload,
                  text: 'Upload',
                  textStyle: Styles.textStyle16.copyWith(
                    color: const Color(0xFFE5E2E2),
                    fontWeight: FontWeight.bold,
                  ),
                  width: 126.w,
                  high: 32,
                  color: kPrimaryColor,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: InkWell(
              onTap: onTakePhoto,
              child: CustomPaint(
                painter: DashedBorderPainter(),
                child: SizedBox(
                  width: 82.w,
                  height: 64.h,
                  child: imageBytes == null
                      ? const Icon(Icons.camera_alt, color: kPrimaryColor)
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(4.r),
                          child: SelectedPhotoPreview(imageBytes: imageBytes!),
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
