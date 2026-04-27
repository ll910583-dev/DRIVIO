import 'package:drivio/features/authentication/presentation/manager/instructor_signup_status.dart';

class InstructorSignupState {
  const InstructorSignupState({required this.status, this.errorMessage});

  final InstructorSignupStatus status;
  final String? errorMessage;

  const InstructorSignupState.initial()
    : this(status: InstructorSignupStatus.initial);

  InstructorSignupState copyWith({
    InstructorSignupStatus? status,
    String? errorMessage,
  }) {
    return InstructorSignupState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
