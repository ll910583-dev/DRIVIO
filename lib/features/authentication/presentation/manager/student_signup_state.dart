import 'package:drivio/features/authentication/presentation/manager/student_signup_status.dart';

class StudentSignupState {
  const StudentSignupState({required this.status, this.errorMessage});

  final StudentSignupStatus status;
  final String? errorMessage;

  const StudentSignupState.initial()
    : this(status: StudentSignupStatus.initial);

  StudentSignupState copyWith({
    StudentSignupStatus? status,
    String? errorMessage,
  }) {
    return StudentSignupState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
