import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UnderReviewViewBody extends StatelessWidget {
  const UnderReviewViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 88.h),
              Icon(
                Icons.check_circle_outline,
                color: const Color(0xFF00B800),
                size: 178.r,
              ),
              SizedBox(height: 42.h),
              Text(
                'Your account is under review',
                textAlign: TextAlign.center,
                style: Styles.textStyle16.copyWith(
                  fontFamily: kInter,
                  color: const Color(0xFF1D1C1C),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Your information is being reviewed.\n'
                'This may take up to 24 hours.\n'
                'We will notify you once it’s approved',
                textAlign: TextAlign.center,
                style: Styles.textStyle14.copyWith(
                  fontFamily: kInter,
                  color: const Color(0xFF3B3B3B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
