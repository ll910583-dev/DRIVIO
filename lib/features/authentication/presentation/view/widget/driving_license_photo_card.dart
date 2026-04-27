import 'dart:typed_data';

import 'package:drivio/constants.dart';
import 'package:drivio/features/authentication/presentation/view/widget/driving_license_placeholder.dart';
import 'package:drivio/features/authentication/presentation/view/widget/selected_photo_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DrivingLicensePhotoCard extends StatelessWidget {
  const DrivingLicensePhotoCard({
    super.key,
    required this.imageBytes,
    required this.onTakePhoto,
  });

  final Uint8List? imageBytes;
  final VoidCallback onTakePhoto;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTakePhoto,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 234.w,
        height: 142.h,
        decoration: BoxDecoration(
          border: Border.all(color: kPrimaryColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
        clipBehavior: Clip.antiAlias,
        child: imageBytes == null
            ? const DrivingLicensePlaceholder()
            : SelectedPhotoPreview(imageBytes: imageBytes!),
      ),
    );
  }
}
