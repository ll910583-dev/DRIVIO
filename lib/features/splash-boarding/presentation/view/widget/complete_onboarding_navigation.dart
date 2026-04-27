import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/splash-boarding/data/data_source/onboarding_local_data_source.dart';
import 'package:get/get.dart';

class CompleteOnboardingNavigation {
  const CompleteOnboardingNavigation._();

  static Future<void> toSignIn() async {
    await const OnboardingLocalDataSource().setOnboardingSeen();
    Get.toNamed(AppRoutes.kSigninView);
  }

  static Future<void> toSignUp() async {
    await const OnboardingLocalDataSource().setOnboardingSeen();
    Get.toNamed(AppRoutes.kSignupView);
  }
}
