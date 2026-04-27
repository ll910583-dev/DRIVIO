import 'package:drivio/features/authentication/data/model/social_auth_user.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_status.dart';

class AuthState {
  const AuthState({required this.status, this.user, this.errorMessage});

  final AuthStatus status;
  final SocialAuthUser? user;
  final String? errorMessage;

  const AuthState.initial() : this(status: AuthStatus.initial);

  AuthState copyWith({
    AuthStatus? status,
    SocialAuthUser? user,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}
