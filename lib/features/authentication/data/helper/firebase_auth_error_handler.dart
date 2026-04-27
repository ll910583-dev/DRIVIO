import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthErrorHandler {
  const FirebaseAuthErrorHandler._();

  static String mapException(Object error) {
    if (error is FirebaseAuthException) {
      return mapCode(error.code);
    }

    return 'Something went wrong. Please try again.';
  }

  static String mapCode(String code) {
    switch (code) {
      case 'user-not-found':
      case 'invalid-credential':
        return 'No account found with this email.';
      case 'no-current-user':
        return 'Please sign in again before verifying your email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'network-request-failed':
        return 'Please check your internet connection.';
      case 'too-many-requests':
        return 'Too many attempts. Try again later.';
      case 'google-sign-in-not-configured':
        return 'Google sign-in is not configured yet. Please add Firebase SHA keys and enable Google provider.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
