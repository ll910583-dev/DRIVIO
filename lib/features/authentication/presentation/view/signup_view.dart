import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/signup_view_body.dart';
import 'package:flutter/material.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: SignupViewBody()));
  }
}
