import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/social_auth_remote_data_source.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/data/model/social_auth_user.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class CompleteSignupCubit extends Cubit<CompleteSignupState> {
  CompleteSignupCubit({
    required SocialAuthRemoteDataSource remoteDataSource,
    required SocialAuthUser user,
  }) : _remoteDataSource = remoteDataSource,
       _user = user,
       super(const CompleteSignupState.initial());

  final SocialAuthRemoteDataSource _remoteDataSource;
  final SocialAuthUser _user;

  void changeRole(bool isStudent) {
    emit(state.copyWith(isStudent: isStudent));
  }

  Future<void> submit({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) async {
    emit(state.copyWith(status: CompleteSignupStatus.loading));

    try {
      final user = _user.copyWith(displayName: fullName, email: email);

      if (state.isStudent) {
        await _remoteDataSource.createStudentProfile(
          user: user,
          phoneNumber: phoneNumber,
        );
        emit(state.copyWith(status: CompleteSignupStatus.success));
        Get.offAllNamed(AppRoutes.kStudentHomeView);
        return;
      }

      await _remoteDataSource.createInstructorBaseProfile(
        user: user,
        phoneNumber: phoneNumber,
      );
      emit(state.copyWith(status: CompleteSignupStatus.success));
      Get.toNamed(
        AppRoutes.kInstructorVerificationView,
        arguments: InstructorReviewData.empty().copyWith(
          fullName: user.displayName,
          email: user.email,
          phoneNumber: phoneNumber,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CompleteSignupStatus.error,
          errorMessage: 'Unable to complete signup. Please try again.',
        ),
      );
    }
  }
}
