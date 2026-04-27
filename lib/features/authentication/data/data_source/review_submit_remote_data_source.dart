import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/features/authentication/data/data_source/instructor_image_upload_service.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ReviewSubmitRemoteDataSource {
  const ReviewSubmitRemoteDataSource({
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  }) : _firestore = firestore,
       _storage = storage;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  Future<void> submitForReview({
    required String userId,
    required InstructorReviewData reviewData,
  }) async {
    await _firestore.collection('instructors').doc(userId).set(
      reviewData.toFirestore(),
      SetOptions(merge: true),
    );

    final imageUploadService = InstructorImageUploadService(
      firestore: _firestore,
      storage: _storage,
    );
    final urls = await imageUploadService.uploadInstructorImages(
      uid: userId,
      nationalIdFront: reviewData.nationalIdFrontFile,
      nationalIdBack: reviewData.nationalIdBackFile,
      drivingLicense: reviewData.drivingLicenseFile,
      carLicense: reviewData.carLicenseFile,
      carPhoto: reviewData.carPhotoFile,
    );
    final data = reviewData.copyWith(
      nationalIdFrontUrl: urls.nationalIdFrontUrl,
      nationalIdBackUrl: urls.nationalIdBackUrl,
      drivingLicenseUrl: urls.drivingLicenseUrl,
      carLicenseUrl: urls.carLicenseUrl,
      carPhotoUrl: urls.carPhotoUrl,
    );

    await _firestore
        .collection('instructors')
        .doc(userId)
        .set(data.toFirestore(), SetOptions(merge: true));
  }
}
