import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EmailVerificationRemoteDataSource {
  const EmailVerificationRemoteDataSource({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  String get currentUserEmail => _firebaseAuth.currentUser?.email ?? '';

  Future<void> sendVerificationEmail() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    await user.sendEmailVerification();
  }

  Future<bool> isCurrentUserEmailVerified() async {
    final refreshedUser = await getRefreshedCurrentUser();
    return refreshedUser.emailVerified;
  }

  Future<User> getRefreshedCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    await user.reload();
    final refreshedUser = _firebaseAuth.currentUser;
    if (refreshedUser == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    return refreshedUser;
  }

  Future<void> markCurrentUserEmailVerified() async {
    final user = await getRefreshedCurrentUser();

    final studentDoc = _firestore.collection('students').doc(user.uid);
    final instructorDoc = _firestore.collection('instructors').doc(user.uid);

    if ((await studentDoc.get()).exists) {
      await studentDoc.set({'emailVerified': true}, SetOptions(merge: true));
      return;
    }

    if ((await instructorDoc.get()).exists) {
      await instructorDoc.set({'emailVerified': true}, SetOptions(merge: true));
    }
  }

  Future<AuthenticatedUserProfile?> getCurrentUserProfile() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(code: 'no-current-user');
    }

    final studentDoc = await _firestore
        .collection('students')
        .doc(user.uid)
        .get();
    final instructorDoc = await _firestore
        .collection('instructors')
        .doc(user.uid)
        .get();

    if (studentDoc.exists && instructorDoc.exists) {
      throw Exception('Duplicate user profile found.');
    }

    if (studentDoc.exists) {
      return AuthenticatedUserProfile(uid: user.uid, role: 'student');
    }

    if (instructorDoc.exists) {
      final data = instructorDoc.data();
      return AuthenticatedUserProfile(
        uid: user.uid,
        role: 'instructor',
        status: data?['status'] as String?,
      );
    }

    return null;
  }
}
