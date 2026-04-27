import 'package:drivio/core/utils/app_background.dart';
import 'package:flutter/material.dart';

import 'widget/boarding_view_body.dart';

class BoardingView extends StatelessWidget {
  const BoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: BoardingViewBody()));
  }
}
