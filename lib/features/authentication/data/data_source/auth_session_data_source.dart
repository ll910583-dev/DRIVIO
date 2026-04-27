import 'package:firebase_auth/firebase_auth.dart';

class AuthSessionDataSource {
  const AuthSessionDataSource({required FirebaseAuth firebaseAuth})
    : _firebaseAuth = firebaseAuth;

  final FirebaseAuth _firebaseAuth;

  Future<User?> getReloadedCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;

    await user.reload();
    return _firebaseAuth.currentUser;
  }

  Future<bool> isCurrentUserEmailVerified() async {
    final user = await getReloadedCurrentUser();
    return user?.emailVerified ?? false;
  }
}
