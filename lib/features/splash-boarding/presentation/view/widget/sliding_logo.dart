import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/assets.dart';

class SlidingLogo extends StatelessWidget {
  const SlidingLogo({
    super.key,
    required AnimationController animationController,
    required Animation<Alignment> leftAlignment,
    required Animation<Alignment> rightAlignment,
  }) : _animationController = animationController,
       _leftAlignment = leftAlignment,
       _rightAlignment = rightAlignment;

  final AnimationController _animationController;
  final Animation<Alignment> _leftAlignment;
  final Animation<Alignment> _rightAlignment;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return RPadding(
          padding: const EdgeInsets.only(right: 18),
          child: Stack(
            children: [
              Align(
                alignment: _leftAlignment.value,
                child: SizedBox(
                  height: 220,
                  width: 220,
                  child: Image.asset(AssetsData.liftLogo, fit: BoxFit.contain),
                ),
              ),
              Align(
                alignment: _rightAlignment.value,
                child: SizedBox(
                  height: 185,
                  width: 185,
                  child: Image.asset(AssetsData.rightLogo, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
