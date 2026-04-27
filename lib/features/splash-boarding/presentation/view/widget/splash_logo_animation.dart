import 'package:drivio/features/splash-boarding/presentation/manager/app_start_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'sliding_logo.dart';

class SplashLogoAnimation extends StatefulWidget {
  const SplashLogoAnimation({super.key});

  @override
  State<SplashLogoAnimation> createState() => _SplashLogoAnimationState();
}

class _SplashLogoAnimationState extends State<SplashLogoAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;
  late final Animation<Alignment> leftAlignment;
  late final Animation<Alignment> rightAlignment;

  @override
  void initState() {
    super.initState();
    initAnimation();
    resolveStartRoute();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlidingLogo(
      animationController: animationController,
      leftAlignment: leftAlignment,
      rightAlignment: rightAlignment,
    );
  }

  void initAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    final curved = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    );

    leftAlignment = AlignmentTween(
      begin: const Alignment(-1.4, 0),
      end: const Alignment(-0.25, 0),
    ).animate(curved);

    rightAlignment = AlignmentTween(
      begin: const Alignment(1.4, 0),
      end: const Alignment(0.4, 0),
    ).animate(curved);

    animationController.forward();
  }

  void resolveStartRoute() {
    Future.delayed(const Duration(milliseconds: 1650), () {
      if (!mounted) return;
      context.read<AppStartCubit>().resolveStartRoute();
    });
  }
}
