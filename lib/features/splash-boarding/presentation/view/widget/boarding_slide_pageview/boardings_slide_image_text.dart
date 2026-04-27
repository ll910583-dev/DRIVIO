import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../boarding_view_body.dart';
import 'boarding_base_layout.dart';
import 'boarding_page_indicator.dart';
import '../../../../../../core/utils/assets.dart';
import '../../../../../../core/utils/styles.dart';

class BoardingsSlideImageText extends StatelessWidget {
  const BoardingsSlideImageText({super.key});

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
            'Welcome',
            textAlign: TextAlign.center,
            style: Styles.textStyle24.copyWith(
              color: const Color(0xff3C3B3B).withValues(alpha: 0.85),
              fontSize: 24.sp,
            ),
          ),
        ],
      ),
    );
  }
}
