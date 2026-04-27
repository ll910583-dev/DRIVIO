import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/instructor_signup_data.dart';
import 'package:firebase_auth/firebase_auth.dart';

class InstructorSignupRemoteDataSource {
  const InstructorSignupRemoteDataSource({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  Future<void> createInstructorAccount(InstructorSignupData signupData) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: signupData.email,
      password: signupData.password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(code: 'unknown');
    }

    await user.updateDisplayName(signupData.fullName);

    await _firestore.collection('instructors').doc(user.uid).set({
      'fullName': signupData.fullName,
      'email': signupData.email,
      'phoneNumber': signupData.phoneNumber,
      'role': 'instructor',
      'status': null,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
