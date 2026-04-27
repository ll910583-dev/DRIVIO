import 'dart:async';

import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/email_verification_remote_data_source.dart';
import 'package:drivio/features/authentication/data/helper/firebase_auth_error_handler.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_state.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class EmailVerificationCubit extends Cubit<EmailVerificationState> {
  EmailVerificationCubit({
    required EmailVerificationRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource,
       super(const EmailVerificationState.initial());

  static const int resendCooldownSeconds = 30;

  final EmailVerificationRemoteDataSource _remoteDataSource;
  Timer? _cooldownTimer;

  String get currentUserEmail => _remoteDataSource.currentUserEmail;

  Future<void> resendVerificationEmail() async {
    if (!state.canResend) return;

    emit(state.copyWith(status: EmailVerificationStatus.sendingEmail));

    try {
      await _remoteDataSource.sendVerificationEmail();
      emit(
        state.copyWith(
          status: EmailVerificationStatus.emailSent,
          successMessage:
              'Verification email sent successfully. Please check your inbox or spam folder.',
        ),
      );
      startCooldown();
    } catch (error) {
      emit(
        state.copyWith(
          status: EmailVerificationStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }

  Future<void> verifyEmail() async {
    emit(state.copyWith(status: EmailVerificationStatus.verifying));

    try {
      final user = await _remoteDataSource.getRefreshedCurrentUser();
      final isVerified = user.emailVerified;

      if (!isVerified) {
        emit(
          state.copyWith(
            status: EmailVerificationStatus.notVerified,
            errorMessage: 'Email is not verified yet',
          ),
        );
        return;
      }

      await _remoteDataSource.markCurrentUserEmailVerified();
      emit(state.copyWith(status: EmailVerificationStatus.verified));
      await navigateAfterVerification();
    } catch (error) {
      emit(
        state.copyWith(
          status: EmailVerificationStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }

  Future<void> navigateAfterVerification() async {
    final profile = await _remoteDataSource.getCurrentUserProfile();
    if (profile == null) {
      Get.offAllNamed(AppRoutes.kSigninView);
      return;
    }

    if (profile.isStudent) {
      Get.offAllNamed(AppRoutes.kStudentHomeView);
      return;
    }

    if (profile.isInstructor && profile.status == 'pending') {
      Get.offAllNamed(AppRoutes.kUnderReviewView);
      return;
    }

    if (profile.isInstructor && profile.status == 'approved') {
      Get.offAllNamed(AppRoutes.kInstructorHomeView);
      return;
    }

    Get.toNamed(AppRoutes.kInstructorVerificationView);
  }

  void startCooldown() {
    _cooldownTimer?.cancel();
    emit(state.copyWith(cooldownSeconds: resendCooldownSeconds));

    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final nextValue = state.cooldownSeconds - 1;
      if (nextValue <= 0) {
        timer.cancel();
        emit(state.copyWith(cooldownSeconds: 0));
        return;
      }

      emit(state.copyWith(cooldownSeconds: nextValue));
    });
  }

  @override
  Future<void> close() {
    _cooldownTimer?.cancel();
    return super.close();
  }
}
