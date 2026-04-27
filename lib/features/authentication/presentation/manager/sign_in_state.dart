import 'package:drivio/features/authentication/presentation/manager/sign_in_status.dart';

class SignInState {
  const SignInState({required this.status, this.errorMessage});

  final SignInStatus status;
  final String? errorMessage;

  const SignInState.initial() : this(status: SignInStatus.initial);

  SignInState copyWith({SignInStatus? status, String? errorMessage}) {
    return SignInState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}
