import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/review_submit_view_body.dart';
import 'package:flutter/material.dart';

class ReviewSubmitView extends StatelessWidget {
  const ReviewSubmitView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: ReviewSubmitViewBody()));
  }
}
