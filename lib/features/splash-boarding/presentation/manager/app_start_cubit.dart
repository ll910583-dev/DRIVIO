import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/auth_session_data_source.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:drivio/features/splash-boarding/data/data_source/app_start_remote_data_source.dart';
import 'package:drivio/features/splash-boarding/data/data_source/onboarding_local_data_source.dart';
import 'package:drivio/features/splash-boarding/presentation/manager/app_start_state.dart';
import 'package:drivio/features/splash-boarding/presentation/manager/app_start_status.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class AppStartCubit extends Cubit<AppStartState> {
  AppStartCubit({
    required OnboardingLocalDataSource onboardingLocalDataSource,
    required AppStartRemoteDataSource remoteDataSource,
    required FirebaseAuth firebaseAuth,
  }) : _onboardingLocalDataSource = onboardingLocalDataSource,
       _remoteDataSource = remoteDataSource,
       _firebaseAuth = firebaseAuth,
       super(const AppStartState.initial());

  final OnboardingLocalDataSource _onboardingLocalDataSource;
  final AppStartRemoteDataSource _remoteDataSource;
  final FirebaseAuth _firebaseAuth;

  Future<void> resolveStartRoute() async {
    emit(state.copyWith(status: AppStartStatus.loading));

    try {
      final onboardingSeen = await _onboardingLocalDataSource
          .isOnboardingSeen();

      if (!onboardingSeen) {
        emit(state.copyWith(status: AppStartStatus.onboardingRequired));
        Get.offAllNamed(AppRoutes.kBoardingView);
        return;
      }

      final currentUser = await AuthSessionDataSource(
        firebaseAuth: _firebaseAuth,
      ).getReloadedCurrentUser();
      if (currentUser == null) {
        emit(state.copyWith(status: AppStartStatus.unauthenticated));
        Get.offAllNamed(AppRoutes.kSigninView);
        return;
      }

      final profile = await _remoteDataSource.getUserProfile(currentUser.uid);
      if (profile == null) {
        emit(state.copyWith(status: AppStartStatus.unauthenticated));
        Get.offAllNamed(AppRoutes.kSigninView);
        return;
      }

      if (profile.isStudent && !currentUser.emailVerified) {
        emit(state.copyWith(status: AppStartStatus.unauthenticated));
        Get.offAllNamed(
          AppRoutes.kVerifyEmailView,
          arguments: currentUser.email ?? '',
        );
        return;
      }

      _navigateAuthenticatedUser(profile);
    } catch (_) {
      emit(
        state.copyWith(
          status: AppStartStatus.error,
          errorMessage: 'Unable to start the app. Please try again.',
        ),
      );
      Get.offAllNamed(AppRoutes.kSigninView);
    }
  }

  void _navigateAuthenticatedUser(AuthenticatedUserProfile profile) {
    if (profile.isStudent) {
      emit(state.copyWith(status: AppStartStatus.studentAuthenticated));
      Get.offAllNamed(AppRoutes.kStudentHomeView);
      return;
    }

    if (profile.isInstructor && profile.status == 'pending') {
      emit(state.copyWith(status: AppStartStatus.instructorPending));
      Get.offAllNamed(AppRoutes.kUnderReviewView);
      return;
    }

    if (profile.isInstructor && profile.status == 'approved') {
      emit(state.copyWith(status: AppStartStatus.instructorApproved));
      Get.offAllNamed(AppRoutes.kInstructorHomeView);
      return;
    }

    emit(state.copyWith(status: AppStartStatus.unauthenticated));
    Get.offAllNamed(AppRoutes.kSigninView);
  }
}
