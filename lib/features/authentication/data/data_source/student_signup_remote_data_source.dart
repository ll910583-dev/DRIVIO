import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/student_signup_data.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentSignupRemoteDataSource {
  const StudentSignupRemoteDataSource({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  Future<void> createStudentAccount(StudentSignupData signupData) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: signupData.email,
      password: signupData.password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(code: 'unknown');
    }

    await user.updateDisplayName(signupData.fullName);
    await user.sendEmailVerification();

    await _firestore.collection('students').doc(user.uid).set({
      'fullName': signupData.fullName,
      'email': signupData.email,
      'phoneNumber': signupData.phoneNumber,
      'role': 'student',
      'emailVerified': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
