class SocialAuthUser {
  const SocialAuthUser({
    required this.uid,
    required this.email,
    required this.displayName,
  });

  final String uid;
  final String email;
  final String displayName;

  SocialAuthUser copyWith({String? uid, String? email, String? displayName}) {
    return SocialAuthUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
    );
  }
}
