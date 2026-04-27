import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvalidPhotoPreview extends StatelessWidget {
  const InvalidPhotoPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.broken_image_outlined, color: kPrimaryColor),
        SizedBox(height: 8.h),
        Text(
          'Invalid image',
          style: Styles.textStyle14.copyWith(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
