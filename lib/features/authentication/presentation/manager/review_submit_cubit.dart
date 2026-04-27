import 'package:drivio/features/authentication/data/data_source/review_submit_remote_data_source.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_state.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_status.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewSubmitCubit extends Cubit<ReviewSubmitState> {
  ReviewSubmitCubit({
    required InstructorReviewData reviewData,
    required ReviewSubmitRemoteDataSource remoteDataSource,
    required FirebaseAuth firebaseAuth,
  }) : _remoteDataSource = remoteDataSource,
       _firebaseAuth = firebaseAuth,
       super(ReviewSubmitState.initial(reviewData));

  final ReviewSubmitRemoteDataSource _remoteDataSource;
  final FirebaseAuth _firebaseAuth;

  void toggleConfirmation(bool isConfirmed) {
    emit(state.copyWith(isConfirmed: isConfirmed));
  }

  Future<void> submitForReview() async {
    if (!state.isConfirmed || state.status == ReviewSubmitStatus.submitting) {
      return;
    }

    final userId = _firebaseAuth.currentUser?.uid;
    if (userId == null) {
      emit(
        state.copyWith(
          status: ReviewSubmitStatus.failure,
          errorMessage: 'You must be signed in before submitting.',
        ),
      );
      return;
    }

    emit(state.copyWith(status: ReviewSubmitStatus.submitting));

    try {
      await _remoteDataSource.submitForReview(
        userId: userId,
        reviewData: state.reviewData,
      );
      emit(state.copyWith(status: ReviewSubmitStatus.success));
    } catch (error) {
      emit(
        state.copyWith(
          status: ReviewSubmitStatus.failure,
          errorMessage: _mapSubmitError(error),
        ),
      );
    }
  }

  String _mapSubmitError(Object error) {
    if (error is ArgumentError) {
      return error.message?.toString() ?? 'Please upload all required images.';
    }

    if (error is FirebaseException) {
      switch (error.code) {
        case 'permission-denied':
          return 'Unable to upload files. Check Firebase Storage rules.';
        case 'unauthenticated':
          return 'You must be signed in before submitting.';
        case 'object-not-found':
          return 'Storage path was not found. Please check Firebase Storage.';
        default:
          return error.message ?? 'Unable to submit your information.';
      }
    }

    return 'Unable to submit your information. Please try again.';
  }
}
