import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'boarding_base_layout.dart';
import 'boarding_page_indicator.dart';
import '../boarding_view_body.dart';
import '../../../../../../core/utils/assets.dart';
import '../../../../../../core/utils/styles.dart';
import '../../../../../../core/widget/custom_filled_buttom.dart';
import '../complete_onboarding_navigation.dart';

class BoardingSlideImageTwoButtons extends StatelessWidget {
  const BoardingSlideImageTwoButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BoardingBaseLayout(
      image: AssetsData.boardingImage,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BoardingPageIndicator(controller: BoardingViewBody.pageController),
          SizedBox(height: 34.h),

          RPadding(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            child: CustomFilledButtom(
              onPressed: CompleteOnboardingNavigation.toSignIn,
              text: 'Sign in',
              textStyle: Styles.textStyle20,
              color: const Color(0xff312C2C),
            ),
          ),

          SizedBox(height: 12.h),

          RPadding(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            child: CustomFilledButtom(
              onPressed: CompleteOnboardingNavigation.toSignUp,
              text: 'Sign up',
              textStyle: Styles.textStyle20,
            ),
          ),
        ],
      ),
    );
  }
}
