import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class InstructorImageUploadUrls {
  const InstructorImageUploadUrls({
    required this.nationalIdFrontUrl,
    required this.nationalIdBackUrl,
    required this.drivingLicenseUrl,
    required this.carLicenseUrl,
    required this.carPhotoUrl,
  });

  final String nationalIdFrontUrl;
  final String nationalIdBackUrl;
  final String drivingLicenseUrl;
  final String carLicenseUrl;
  final String carPhotoUrl;

  Map<String, dynamic> toFirestore() {
    return {
      'nationalIdFrontUrl': nationalIdFrontUrl,
      'nationalIdBackUrl': nationalIdBackUrl,
      'drivingLicenseUrl': drivingLicenseUrl,
      'carLicenseUrl': carLicenseUrl,
      'carPhotoUrl': carPhotoUrl,
    };
  }
}

class InstructorImageUploadService {
  const InstructorImageUploadService({
    required FirebaseStorage storage,
    required FirebaseFirestore firestore,
  }) : _storage = storage,
       _firestore = firestore;

  final FirebaseStorage _storage;
  final FirebaseFirestore _firestore;

  Future<InstructorImageUploadUrls> uploadInstructorImages({
    required String uid,
    required File? nationalIdFront,
    required File? nationalIdBack,
    required File? drivingLicense,
    required File? carLicense,
    required File? carPhoto,
  }) async {
    final urls = await Future.wait<String>([
      _uploadImage(
        image: _requireImage(nationalIdFront, 'National ID Front'),
        path: 'users/$uid/national_id/front.jpg',
      ),
      _uploadImage(
        image: _requireImage(nationalIdBack, 'National ID Back'),
        path: 'users/$uid/national_id/back.jpg',
      ),
      _uploadImage(
        image: _requireImage(drivingLicense, 'Driving License'),
        path: 'users/$uid/licenses/driving_license.jpg',
      ),
      _uploadImage(
        image: _requireImage(carLicense, 'Car License'),
        path: 'users/$uid/licenses/car_license.jpg',
      ),
      _uploadImage(
        image: _requireImage(carPhoto, 'Car Photo'),
        path: 'users/$uid/car/car_photo.jpg',
      ),
    ]);

    return InstructorImageUploadUrls(
      nationalIdFrontUrl: urls[0],
      nationalIdBackUrl: urls[1],
      drivingLicenseUrl: urls[2],
      carLicenseUrl: urls[3],
      carPhotoUrl: urls[4],
    );
  }

  Future<void> saveInstructorImageUrls({
    required String uid,
    required InstructorImageUploadUrls urls,
  }) async {
    await _firestore
        .collection('instructors')
        .doc(uid)
        .update(urls.toFirestore());
  }

  Future<InstructorImageUploadUrls> uploadAndSaveInstructorImages({
    required String uid,
    required File? nationalIdFront,
    required File? nationalIdBack,
    required File? drivingLicense,
    required File? carLicense,
    required File? carPhoto,
  }) async {
    final urls = await uploadInstructorImages(
      uid: uid,
      nationalIdFront: nationalIdFront,
      nationalIdBack: nationalIdBack,
      drivingLicense: drivingLicense,
      carLicense: carLicense,
      carPhoto: carPhoto,
    );

    await saveInstructorImageUrls(uid: uid, urls: urls);
    return urls;
  }

  Future<String> _uploadImage({
    required File image,
    required String path,
  }) async {
    final reference = _storage.ref(path);
    final bytes = await image.readAsBytes();
    final extension = image.path.split('.').last.toLowerCase();
    final contentType = switch (extension) {
      'png' => 'image/png',
      'webp' => 'image/webp',
      'heic' => 'image/heic',
      _ => 'image/jpeg',
    };

    final task = await reference.putData(
      bytes,
      SettableMetadata(contentType: contentType),
    );

    return task.ref.getDownloadURL();
  }

  File _requireImage(File? image, String fieldName) {
    if (image == null) {
      throw ArgumentError('$fieldName image is required.');
    }

    return image;
  }
}
