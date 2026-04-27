import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignInRemoteDataSource {
  const SignInRemoteDataSource({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  Future<AuthenticatedUserProfile?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = userCredential.user?.uid;
    if (uid == null) return null;

    return getUserProfile(uid);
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
}
