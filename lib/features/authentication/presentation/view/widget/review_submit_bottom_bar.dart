import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewSubmitBottomBar extends StatelessWidget {
  const ReviewSubmitBottomBar({
    super.key,
    required this.isEnabled,
    required this.isLoading,
    required this.onBack,
    required this.onSubmit,
  });

  final bool isEnabled;
  final bool isLoading;
  final VoidCallback onBack;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
            child: Row(
              children: [
                Icon(Icons.chevron_left, size: 22.r),
                SizedBox(width: 8.w),
                Text(
                  'Back',
                  style: Styles.textStyle20.copyWith(
                    color: const Color(0xFF1D1C1C),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 28.w),
        Expanded(
          child: CustomFilledButtom(
            onPressed: isEnabled && !isLoading ? onSubmit : null,
            text: isLoading ? 'Submitting...' : 'Submit for review',
            textStyle: Styles.textStyle20.copyWith(
              color: const Color(0xFFE5E2E2),
            ),
            color: isEnabled ? kPrimaryColor : const Color(0xFF8A8A8A),
            high: 56,
          ),
        ),
      ],
    );
  }
}
