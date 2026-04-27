import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyIdentityPhoto extends StatelessWidget {
  const EmptyIdentityPhoto({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.camera_alt, color: kPrimaryColor),
        SizedBox(height: 8.h),
        Text(
          'Take Photo',
          style: Styles.textStyle14.copyWith(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: Styles.textStyle12.copyWith(
            color: const Color(0xFF6B6B6B),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
