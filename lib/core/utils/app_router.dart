import 'package:get/get.dart';

import '../../features/authentication/presentation/view/complete_signup_view.dart';
import '../../features/authentication/presentation/view/driving_license_details_view.dart';
import '../../features/home/instructor_view/presentation/view/instructor_home_view.dart';
import '../../features/authentication/presentation/view/instructor_car_details_view.dart';
import '../../features/authentication/presentation/view/instructor_verification_view.dart';
import '../../features/authentication/presentation/view/review_submit_view.dart';
import '../../features/authentication/presentation/view/signin_view.dart';
import '../../features/authentication/presentation/view/signup_view.dart';
import '../../features/home/student_view/presentation/view/student_home_view.dart';
import '../../features/authentication/presentation/view/under_review_view.dart';
import '../../features/authentication/presentation/view/verify_email_view.dart';
import '../../features/splash-boarding/presentation/view/boarding_view.dart';
import '../../features/splash-boarding/presentation/view/splash_view.dart';

abstract class AppRoutes {
  static const kSplashView = "/";
  static const kBoardingView = "/BoardingView";
  static const kSigninView = "/SigninView";
  static const kSignupView = "/SignupView";
  static const kVerifyEmailView = "/VerifyEmailView";
  static const kCompleteSignupView = "/CompleteSignupView";
  static const kInstructorVerificationView = "/InstructorVerificationView";
  static const kDrivingLicenseDetailsView = "/DrivingLicenseDetailsView";
  static const kInstructorCarDetailsView = "/InstructorCarDetailsView";
  static const kReviewSubmitView = "/ReviewSubmitView";
  static const kUnderReviewView = "/UnderReviewView";
  static const kStudentHomeView = "/StudentHomeView";
  static const kInstructorHomeView = "/InstructorHomeView";
  static final routes = [
    GetPage(name: kSplashView, page: () => const SplashView()),
    GetPage(name: kBoardingView, page: () => const BoardingView()),
    GetPage(name: kSigninView, page: () => const SigninView()),
    GetPage(name: kSignupView, page: () => const SignupView()),
    GetPage(name: kVerifyEmailView, page: () => const VerifyEmailView()),
    GetPage(name: kCompleteSignupView, page: () => const CompleteSignupView()),
    GetPage(
      name: kInstructorVerificationView,
      page: () => const InstructorVerificationView(),
    ),
    GetPage(
      name: kDrivingLicenseDetailsView,
      page: () => const DrivingLicenseDetailsView(),
    ),
    GetPage(
      name: kInstructorCarDetailsView,
      page: () => const InstructorCarDetailsView(),
    ),
    GetPage(name: kReviewSubmitView, page: () => const ReviewSubmitView()),
    GetPage(name: kUnderReviewView, page: () => const UnderReviewView()),
    GetPage(name: kStudentHomeView, page: () => const StudentHomeView()),
    GetPage(name: kInstructorHomeView, page: () => const InstructorHomeView()),
  ];
}
