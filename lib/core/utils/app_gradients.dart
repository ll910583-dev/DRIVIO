import 'package:flutter/material.dart';

abstract class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE2E2E2), Color(0xFFE2E2E2), Color(0xFF7C7C7C)],
    stops: [0.0, 0.58173, 1.0],
  );

  static LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      const Color(0xFF163A53),
      const Color(0xFF163A53).withValues(alpha: 1.5),
      const Color(0xFF9D9898).withValues(alpha: 1.2),
      const Color(0xFF9D9898),

      // Color(0xFF163A53).withValues(alpha: .85),
    ],
    stops: const [0.56, 0.2, 1.5, 1],
  );
}
