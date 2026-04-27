import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'boarding_base_layout.dart';
import 'boarding_page_indicator.dart';
import '../boarding_view_body.dart';
import '../../../../../../core/utils/assets.dart';
import '../../../../../../core/utils/styles.dart';
import '../../../../../../core/widget/custom_filled_buttom.dart';

class BoardingSlideTextButton extends StatelessWidget {
  const BoardingSlideTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BoardingBaseLayout(
      image: AssetsData.boardingImage,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BoardingPageIndicator(controller: BoardingViewBody.pageController),
          SizedBox(height: 34.h),

          Text(
            'Your app for fair deals',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w700,
              fontSize: 24.sp,
              height: 1.2,
              color: const Color(0xFF302F2F),
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            'Learn to drive step by step, the easy way',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              height: 1.25,
              color: const Color(0xFF272626),
            ),
          ),

          SizedBox(height: 38.h),

          RPadding(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            child: CustomFilledButtom(
              onPressed: () {
                BoardingViewBody.goToPage(2);
              },
              text: 'Continue',
              textStyle: Styles.textStyle20.copyWith(fontSize: 20.sp),
            ),
          ),
        ],
      ),
    );
  }
}
