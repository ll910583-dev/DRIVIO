import 'dart:io';
import 'dart:typed_data';

import 'package:drivio/features/authentication/presentation/manager/transmission_type.dart';

class InstructorReviewData {
  const InstructorReviewData({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.carBrand,
    required this.carModel,
    required this.carYear,
    required this.plateNumber,
    required this.experienceYears,
    required this.transmission,
    required this.nationalIdFrontUrl,
    required this.nationalIdBackUrl,
    required this.drivingLicenseUrl,
    required this.carLicenseUrl,
    required this.carPhotoUrl,
    this.nationalIdFrontFile,
    this.nationalIdBackFile,
    this.drivingLicenseFile,
    this.carLicenseFile,
    this.carPhotoFile,
    this.carPhotoBytes,
  });

  final String fullName;
  final String email;
  final String phoneNumber;
  final String carBrand;
  final String carModel;
  final int carYear;
  final String plateNumber;
  final int experienceYears;
  final TransmissionType transmission;
  final String nationalIdFrontUrl;
  final String nationalIdBackUrl;
  final String drivingLicenseUrl;
  final String carLicenseUrl;
  final String carPhotoUrl;
  final File? nationalIdFrontFile;
  final File? nationalIdBackFile;
  final File? drivingLicenseFile;
  final File? carLicenseFile;
  final File? carPhotoFile;
  final Uint8List? carPhotoBytes;

  factory InstructorReviewData.empty() {
    return const InstructorReviewData(
      fullName: '',
      email: '',
      phoneNumber: '',
      carBrand: '',
      carModel: '',
      carYear: 0,
      plateNumber: '',
      experienceYears: 0,
      transmission: TransmissionType.manual,
      nationalIdFrontUrl: '',
      nationalIdBackUrl: '',
      drivingLicenseUrl: '',
      carLicenseUrl: '',
      carPhotoUrl: '',
    );
  }

  InstructorReviewData copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
    String? carBrand,
    String? carModel,
    int? carYear,
    String? plateNumber,
    int? experienceYears,
    TransmissionType? transmission,
    String? nationalIdFrontUrl,
    String? nationalIdBackUrl,
    String? drivingLicenseUrl,
    String? carLicenseUrl,
    String? carPhotoUrl,
    File? nationalIdFrontFile,
    File? nationalIdBackFile,
    File? drivingLicenseFile,
    File? carLicenseFile,
    File? carPhotoFile,
    Uint8List? carPhotoBytes,
  }) {
    return InstructorReviewData(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      carBrand: carBrand ?? this.carBrand,
      carModel: carModel ?? this.carModel,
      carYear: carYear ?? this.carYear,
      plateNumber: plateNumber ?? this.plateNumber,
      experienceYears: experienceYears ?? this.experienceYears,
      transmission: transmission ?? this.transmission,
      nationalIdFrontUrl: nationalIdFrontUrl ?? this.nationalIdFrontUrl,
      nationalIdBackUrl: nationalIdBackUrl ?? this.nationalIdBackUrl,
      drivingLicenseUrl: drivingLicenseUrl ?? this.drivingLicenseUrl,
      carLicenseUrl: carLicenseUrl ?? this.carLicenseUrl,
      carPhotoUrl: carPhotoUrl ?? this.carPhotoUrl,
      nationalIdFrontFile: nationalIdFrontFile ?? this.nationalIdFrontFile,
      nationalIdBackFile: nationalIdBackFile ?? this.nationalIdBackFile,
      drivingLicenseFile: drivingLicenseFile ?? this.drivingLicenseFile,
      carLicenseFile: carLicenseFile ?? this.carLicenseFile,
      carPhotoFile: carPhotoFile ?? this.carPhotoFile,
      carPhotoBytes: carPhotoBytes ?? this.carPhotoBytes,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'carBrand': carBrand,
      'carModel': carModel,
      'carYear': carYear,
      'plateNumber': plateNumber,
      'experienceYears': experienceYears,
      'transmission': transmission.name,
      'nationalIdFrontUrl': nationalIdFrontUrl,
      'nationalIdBackUrl': nationalIdBackUrl,
      'drivingLicenseUrl': drivingLicenseUrl,
      'carLicenseUrl': carLicenseUrl,
      'carPhotoUrl': carPhotoUrl,
      'status': 'pending',
    };
  }
}
