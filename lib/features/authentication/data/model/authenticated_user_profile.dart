class AuthenticatedUserProfile {
  const AuthenticatedUserProfile({
    required this.uid,
    required this.role,
    this.status,
  });

  final String uid;
  final String role;
  final String? status;

  bool get isStudent => role == 'student';
  bool get isInstructor => role == 'instructor';
}
