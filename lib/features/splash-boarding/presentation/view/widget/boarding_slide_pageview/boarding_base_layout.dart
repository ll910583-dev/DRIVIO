import 'package:flutter/material.dart';

class BoardingBaseLayout extends StatelessWidget {
  final Widget child;
  final String image;

  const BoardingBaseLayout({
    super.key,
    required this.child,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(flex: 2),
        Expanded(
          flex: 5,
          child: Center(child: Image.asset(image, fit: BoxFit.contain)),
        ),

        Expanded(flex: 4, child: child),
      ],
    );
  }
}
