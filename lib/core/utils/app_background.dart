import 'package:flutter/material.dart';

import 'app_gradients.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.primaryGradient),
      child: SizedBox.expand(child: SafeArea(child: child)),
    );
  }
}
