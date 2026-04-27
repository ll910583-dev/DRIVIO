import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/instructor_car_details_view_body.dart';
import 'package:flutter/material.dart';

class InstructorCarDetailsView extends StatelessWidget {
  const InstructorCarDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AppBackground(child: InstructorCarDetailsViewBody()),
    );
  }
}
