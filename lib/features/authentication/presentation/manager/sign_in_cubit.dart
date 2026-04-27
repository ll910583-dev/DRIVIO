import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/auth_session_data_source.dart';
import 'package:drivio/features/authentication/data/data_source/sign_in_remote_data_source.dart';
import 'package:drivio/features/authentication/data/helper/firebase_auth_error_handler.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_state.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_status.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit({
    required SignInRemoteDataSource remoteDataSource,
    required FirebaseAuth firebaseAuth,
  }) : _remoteDataSource = remoteDataSource,
       _authSessionDataSource = AuthSessionDataSource(
         firebaseAuth: firebaseAuth,
       ),
       super(const SignInState.initial());

  final SignInRemoteDataSource _remoteDataSource;
  final AuthSessionDataSource _authSessionDataSource;

  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: SignInStatus.loading));

    try {
      final profile = await _remoteDataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (profile == null) {
        emit(
          state.copyWith(
            status: SignInStatus.error,
            errorMessage: 'Something went wrong. Please try again.',
          ),
        );
        return;
      }

      final isEmailVerified = await _authSessionDataSource
          .isCurrentUserEmailVerified();
      if (profile.isStudent && !isEmailVerified) {
        emit(state.copyWith(status: SignInStatus.success));
        Get.offAllNamed(AppRoutes.kVerifyEmailView, arguments: email);
        return;
      }

      emit(state.copyWith(status: SignInStatus.success));
      _navigateAuthenticatedUser(profile);
    } catch (error) {
      emit(
        state.copyWith(
          status: SignInStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }

  void _navigateAuthenticatedUser(AuthenticatedUserProfile profile) {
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
