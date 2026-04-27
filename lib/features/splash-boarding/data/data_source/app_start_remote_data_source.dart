import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/model/authenticated_user_profile.dart';

class AppStartRemoteDataSource {
  const AppStartRemoteDataSource({required FirebaseFirestore firestore})
    : _firestore = firestore;

  final FirebaseFirestore _firestore;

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
