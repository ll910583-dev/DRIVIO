import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_status.dart';

class ReviewSubmitState {
  const ReviewSubmitState({
    required this.reviewData,
    required this.status,
    required this.isConfirmed,
    this.errorMessage,
  });

  final InstructorReviewData reviewData;
  final ReviewSubmitStatus status;
  final bool isConfirmed;
  final String? errorMessage;

  factory ReviewSubmitState.initial(InstructorReviewData reviewData) {
    return ReviewSubmitState(
      reviewData: reviewData,
      status: ReviewSubmitStatus.initial,
      isConfirmed: false,
    );
  }

  ReviewSubmitState copyWith({
    InstructorReviewData? reviewData,
    ReviewSubmitStatus? status,
    bool? isConfirmed,
    String? errorMessage,
  }) {
    return ReviewSubmitState(
      reviewData: reviewData ?? this.reviewData,
      status: status ?? this.status,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      errorMessage: errorMessage,
    );
  }
}
