import 'package:drivio/features/authentication/presentation/manager/complete_signup_status.dart';

class CompleteSignupState {
  const CompleteSignupState({
    required this.status,
    required this.isStudent,
    this.errorMessage,
  });

  final CompleteSignupStatus status;
  final bool isStudent;
  final String? errorMessage;

  const CompleteSignupState.initial()
    : this(status: CompleteSignupStatus.initial, isStudent: true);

  CompleteSignupState copyWith({
    CompleteSignupStatus? status,
    bool? isStudent,
    String? errorMessage,
  }) {
    return CompleteSignupState(
      status: status ?? this.status,
      isStudent: isStudent ?? this.isStudent,
      errorMessage: errorMessage,
    );
  }
}
