import 'package:drivio/features/authentication/presentation/view/widget/under_review_view_body.dart';
import 'package:flutter/material.dart';

class UnderReviewView extends StatelessWidget {
  const UnderReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return const PopScope(
      canPop: false,
      child: Scaffold(body: UnderReviewViewBody()),
    );
  }
}
