import 'package:drivio/features/authentication/presentation/manager/email_verification_status.dart';

class EmailVerificationState {
  const EmailVerificationState({
    required this.status,
    required this.cooldownSeconds,
    this.errorMessage,
    this.successMessage,
  });

  final EmailVerificationStatus status;
  final int cooldownSeconds;
  final String? errorMessage;
  final String? successMessage;

  bool get canResend => cooldownSeconds == 0;

  const EmailVerificationState.initial()
    : this(status: EmailVerificationStatus.initial, cooldownSeconds: 0);

  EmailVerificationState copyWith({
    EmailVerificationStatus? status,
    int? cooldownSeconds,
    String? errorMessage,
    String? successMessage,
  }) {
    return EmailVerificationState(
      status: status ?? this.status,
      cooldownSeconds: cooldownSeconds ?? this.cooldownSeconds,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}
