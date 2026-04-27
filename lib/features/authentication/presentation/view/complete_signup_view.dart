import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/complete_signup_view_body.dart';
import 'package:flutter/material.dart';

class CompleteSignupView extends StatelessWidget {
  const CompleteSignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: CompleteSignupViewBody()));
  }
}
