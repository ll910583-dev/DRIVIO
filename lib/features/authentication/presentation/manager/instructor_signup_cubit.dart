import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/instructor_signup_remote_data_source.dart';
import 'package:drivio/features/authentication/data/helper/firebase_auth_error_handler.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/data/model/instructor_signup_data.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class InstructorSignupCubit extends Cubit<InstructorSignupState> {
  InstructorSignupCubit({
    required InstructorSignupRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource,
       super(const InstructorSignupState.initial());

  final InstructorSignupRemoteDataSource _remoteDataSource;

  Future<void> createAccount(InstructorSignupData signupData) async {
    emit(state.copyWith(status: InstructorSignupStatus.loading));

    try {
      await _remoteDataSource.createInstructorAccount(signupData);
      emit(state.copyWith(status: InstructorSignupStatus.success));
      Get.toNamed(
        AppRoutes.kInstructorVerificationView,
        arguments: InstructorReviewData.empty().copyWith(
          fullName: signupData.fullName,
          email: signupData.email,
          phoneNumber: signupData.phoneNumber,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: InstructorSignupStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }
}
