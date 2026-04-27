import 'package:drivio/core/utils/app_background.dart';
import 'package:drivio/features/authentication/presentation/view/widget/driving_license_details_view_body.dart';
import 'package:flutter/material.dart';

class DrivingLicenseDetailsView extends StatelessWidget {
  const DrivingLicenseDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AppBackground(child: DrivingLicenseDetailsViewBody()),
    );
  }
}
