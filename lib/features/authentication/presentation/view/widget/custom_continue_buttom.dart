import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/styles.dart';

class CustomContinueButtom extends StatelessWidget {
  const CustomContinueButtom({
    super.key,
    required this.onPressed,
    required this.text,
    this.width = double.infinity,
    this.high = 56,
    required this.logo,
  });
  final void Function()? onPressed;
  final String text;
  final double? width, high;
  final bool enableWidget = true;
  final String logo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: high,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xffEDE9E9),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(14.r),
          ),

          elevation: 0,
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            SizedBox(width: 40.w),
            Image.asset(logo, fit: BoxFit.contain, height: 24.h, width: 24.w),
            SizedBox(width: 12.w),
            Text(text, style: Styles.textStyle16),
          ],
        ),
      ),
    );
  }
}
