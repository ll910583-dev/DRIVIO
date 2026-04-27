import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/instructor_verification_view_body.dart';
import 'package:flutter/material.dart';

class InstructorVerificationView extends StatelessWidget {
  const InstructorVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AppBackground(child: InstructorVerificationViewBody()),
    );
  }
}
