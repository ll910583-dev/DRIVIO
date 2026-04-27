import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/verify_email_view_body.dart';
import 'package:flutter/material.dart';

class VerifyEmailView extends StatelessWidget {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: AppBackground(child: VerifyEmailViewBody()));
  }
}
