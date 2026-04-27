import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BoardingPageIndicator extends StatelessWidget {
  const BoardingPageIndicator({
    required this.controller,
    this.count = 3,
    super.key,
  });

  final PageController controller;
  final int count;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: const WormEffect(
        activeDotColor: Colors.white,
        dotColor: Color(0xff6D6363),
        dotHeight: 12,
        dotWidth: 12,
        spacing: 8,
      ),
    );
  }
}
