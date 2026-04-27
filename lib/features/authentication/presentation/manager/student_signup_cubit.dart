import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/features/authentication/data/data_source/student_signup_remote_data_source.dart';
import 'package:drivio/features/authentication/data/helper/firebase_auth_error_handler.dart';
import 'package:drivio/features/authentication/data/model/student_signup_data.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class StudentSignupCubit extends Cubit<StudentSignupState> {
  StudentSignupCubit({required StudentSignupRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource,
      super(const StudentSignupState.initial());

  final StudentSignupRemoteDataSource _remoteDataSource;

  Future<void> createAccount(StudentSignupData signupData) async {
    emit(state.copyWith(status: StudentSignupStatus.loading));

    try {
      await _remoteDataSource.createStudentAccount(signupData);
      emit(state.copyWith(status: StudentSignupStatus.verificationSent));
      Get.toNamed(AppRoutes.kVerifyEmailView, arguments: signupData.email);
    } catch (error) {
      emit(
        state.copyWith(
          status: StudentSignupStatus.error,
          errorMessage: FirebaseAuthErrorHandler.mapException(error),
        ),
      );
    }
  }
}
