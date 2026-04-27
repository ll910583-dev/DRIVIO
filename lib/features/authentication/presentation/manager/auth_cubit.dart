import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/auth_session_data_source.dart';
import 'package:drivio/features/authentication/data/data_source/social_auth_remote_data_source.dart';
import 'package:drivio/features/authentication/data/helper/firebase_auth_error_handler.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:drivio/features/authentication/data/model/social_auth_result.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_state.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_status.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required SocialAuthRemoteDataSource remoteDataSource,
    required FirebaseAuth firebaseAuth,
  }) : _remoteDataSource = remoteDataSource,
       _authSessionDataSource = AuthSessionDataSource(
         firebaseAuth: firebaseAuth,
       ),
       super(const AuthState.initial());

  final SocialAuthRemoteDataSource _remoteDataSource;
  final AuthSessionDataSource _authSessionDataSource;

  Future<void> signInWithGoogle() async {
    await _signIn(_remoteDataSource.signInWithGoogle);
  }

  Future<void> _signIn(
    Future<SocialAuthResult?> Function() signInCallback,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await signInCallback();
      if (result == null) {
        emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: 'Sign in was cancelled.',
          ),
        );
        return;
      }

      if (result.isNewUser) {
        emit(state.copyWith(status: AuthStatus.newUser, user: result.user));
        Get.toNamed(AppRoutes.kCompleteSignupView, arguments: result.user);
        return;
      }

      emit(state.copyWith(status: AuthStatus.existingUser, user: result.user));
      final isEmailVerified = await _authSessionDataSource
          .isCurrentUserEmailVerified();
      if (result.profile!.isStudent && !isEmailVerified) {
        Get.offAllNamed(
          AppRoutes.kVerifyEmailView,
          arguments: result.user.email,
        );
        return;
      }

      _navigateExistingUser(result.profile!);
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }

  void _navigateExistingUser(AuthenticatedUserProfile profile) {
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
}
