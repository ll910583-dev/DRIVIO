import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewConfirmationBox extends StatelessWidget {
  const ReviewConfirmationBox({
    super.key,
    required this.isConfirmed,
    required this.onChanged,
  });

  final bool isConfirmed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!isConfirmed),
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        height: 44.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: kPrimaryColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            SizedBox(width: 44.w),
            SizedBox(
              width: 24.w,
              height: 24.h,
              child: Checkbox(
                value: isConfirmed,
                onChanged: (value) => onChanged(value ?? false),
                activeColor: Colors.blue,
                visualDensity: const VisualDensity(vertical: -4),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            SizedBox(width: 37.w),
            Expanded(
              child: Text(
                'I confirm that all information is correct',
                style: Styles.textStyle12.copyWith(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
