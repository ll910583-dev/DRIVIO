import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:drivio/features/authentication/data/model/social_auth_result.dart';
import 'package:drivio/features/authentication/data/model/social_auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SocialAuthRemoteDataSource {
  SocialAuthRemoteDataSource({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  bool _isGoogleInitialized = false;

  Future<SocialAuthResult?> signInWithGoogle() async {
    await _initializeGoogle();

    await GoogleSignIn.instance.signOut();

    final googleUser = await GoogleSignIn.instance.authenticate();
    final googleAuth = googleUser.authentication;
    if (googleAuth.idToken == null) {
      throw FirebaseAuthException(
        code: 'google-sign-in-not-configured',
        message:
            'Google Sign-In is not configured correctly for this Firebase project.',
      );
    }

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    return _buildAuthResult(userCredential.user);
  }

  Future<AuthenticatedUserProfile?> getUserProfile(String uid) async {
    final studentDoc = await _firestore.collection('students').doc(uid).get();
    final instructorDoc = await _firestore
        .collection('instructors')
        .doc(uid)
        .get();

    if (studentDoc.exists && instructorDoc.exists) {
      throw Exception('Duplicate user profile found.');
    }

    if (studentDoc.exists) {
      return AuthenticatedUserProfile(uid: uid, role: 'student');
    }

    if (instructorDoc.exists) {
      final data = instructorDoc.data();
      return AuthenticatedUserProfile(
        uid: uid,
        role: 'instructor',
        status: data?['status'] as String?,
      );
    }

    return null;
  }

  Future<void> createStudentProfile({
    required SocialAuthUser user,
    required String phoneNumber,
  }) async {
    await _ensureUserDoesNotExist(user.uid);

    await _firestore.collection('students').doc(user.uid).set({
      'fullName': user.displayName,
      'email': user.email,
      'phoneNumber': phoneNumber,
      'role': 'student',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> createInstructorBaseProfile({
    required SocialAuthUser user,
    required String phoneNumber,
  }) async {
    await _ensureUserDoesNotExist(user.uid);

    await _firestore.collection('instructors').doc(user.uid).set({
      'fullName': user.displayName,
      'email': user.email,
      'phoneNumber': phoneNumber,
      'role': 'instructor',
      'status': null,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _initializeGoogle() async {
    if (_isGoogleInitialized) return;

    await GoogleSignIn.instance.initialize();
    _isGoogleInitialized = true;
  }

  Future<SocialAuthResult?> _buildAuthResult(User? firebaseUser) async {
    if (firebaseUser == null) return null;

    final user = SocialAuthUser(
      uid: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      displayName: firebaseUser.displayName ?? '',
    );
    final profile = await getUserProfile(user.uid);

    if (profile == null) return SocialAuthResult.newUser(user);
    return SocialAuthResult.existingUser(user, profile);
  }

  Future<void> _ensureUserDoesNotExist(String uid) async {
    final profile = await getUserProfile(uid);
    if (profile != null) {
      throw Exception('User profile already exists.');
    }
  }
}
