import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants.dart';

class CustomFilledButtom extends StatelessWidget {
  const CustomFilledButtom({
    super.key,
    required this.onPressed,
    required this.text,
    required this.textStyle,
    this.color = kPrimaryColor,
    this.width = double.infinity,
    this.high = 56,
  });
  final void Function()? onPressed;
  final String text;
  final TextStyle? textStyle;
  final double? width, high;
  final Color color;
  final bool enableWidget = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: high,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: const Color(0xFFE5E2E2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Text(text, style: textStyle),
      ),
    );
  }
}
