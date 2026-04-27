import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewInfoRow extends StatelessWidget {
  const ReviewInfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Styles.textStyle16.copyWith(color: Colors.black)),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              value.isEmpty ? '-' : value,
              style: Styles.textStyle14.copyWith(color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }
}
