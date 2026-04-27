import 'package:drivio/features/splash-boarding/presentation/view/widget/boarding_slide_pageview/boarding_slide_text_button.dart';
import 'package:flutter/material.dart';

import 'boarding_slide_pageview/boarding_slide_image_two_buttons.dart';
import 'boarding_slide_pageview/boardings_slide_image_text.dart';

class BoardingViewBody extends StatefulWidget {
  const BoardingViewBody({super.key});
  static final PageController pageController = PageController(initialPage: 0);

  static void goToPage(int page) {
    pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  @override
  State<BoardingViewBody> createState() => _BoardingViewBodyState();
}

class _BoardingViewBodyState extends State<BoardingViewBody> {
  final List<Widget> _onBoardingPages = const [
    BoardingsSlideImageText(),
    BoardingSlideTextButton(),
    BoardingSlideImageTwoButtons(),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: PageView(
            controller: BoardingViewBody.pageController,
            children: _onBoardingPages,
          ),
        ),
      ],
    );
  }
}
