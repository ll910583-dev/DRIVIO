import 'package:drivio/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RolePill extends StatelessWidget {
  const RolePill({
    super.key,
    required this.active,
    required this.text,
    required this.onTap,
  });

  final bool active;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 125),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: active ? const Color(0xff35739F) : const Color(0xFFC5C5C5),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: kRoboto,
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              color: active ? Colors.white : Colors.black,
              height: 1,
              letterSpacing: -0.32,
            ),
          ),
        ),
      ),
    );
  }
}
