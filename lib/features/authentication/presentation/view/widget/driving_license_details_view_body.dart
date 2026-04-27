import 'dart:io';
import 'dart:typed_data';

import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/view/widget/car_license_upload_card.dart';
import 'package:drivio/features/authentication/presentation/view/widget/driving_license_photo_card.dart';
import 'package:drivio/features/authentication/presentation/view/widget/instructor_verification_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class DrivingLicenseDetailsViewBody extends StatefulWidget {
  const DrivingLicenseDetailsViewBody({super.key});

  @override
  State<DrivingLicenseDetailsViewBody> createState() =>
      _DrivingLicenseDetailsViewBodyState();
}

class _DrivingLicenseDetailsViewBodyState
    extends State<DrivingLicenseDetailsViewBody> {
  final ImagePicker _imagePicker = ImagePicker();
  Uint8List? _drivingLicenseImage;
  Uint8List? _carLicenseImage;
  File? _drivingLicenseFile;
  File? _carLicenseFile;

  @override
  Widget build(BuildContext context) {
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(text: 'Driving License Details'),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(left: 32.w),
            child: Text(
              'Upload Photo of your driving license',
              style: Styles.textStyle16.copyWith(
                color: const Color(0xFF3B3B3B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 82.h),
          Center(
            child: DrivingLicensePhotoCard(
              imageBytes: _drivingLicenseImage,
              onTakePhoto: () => _pickImage(
                source: ImageSource.camera,
                target: _LicenseTarget.driving,
              ),
            ),
          ),
          SizedBox(height: 32.h),
          Center(
            child: CustomFilledButtom(
              onPressed: () => _pickImage(
                source: ImageSource.gallery,
                target: _LicenseTarget.driving,
              ),
              text: 'Upload',
              textStyle: Styles.textStyle20.copyWith(
                color: const Color(0xFFE5E2E2),
              ),
              width: 155.w,
              high: 44,
              color: kPrimaryColor,
            ),
          ),
          SizedBox(height: 38.h),
          CarLicenseUploadCard(
            imageBytes: _carLicenseImage,
            onUpload: () => _pickImage(
              source: ImageSource.gallery,
              target: _LicenseTarget.car,
            ),
            onTakePhoto: () => _pickImage(
              source: ImageSource.camera,
              target: _LicenseTarget.car,
            ),
          ),
          const Spacer(),
          InstructorVerificationBottomBar(
            onBack: Get.back,
            onNext: _onNextPressed,
          ),
          SizedBox(height: 124.h),
        ],
      ),
    );
  }

  Future<void> _pickImage({
    required ImageSource source,
    required _LicenseTarget target,
  }) async {
    final pickedImage = await _imagePicker.pickImage(
      source: source,
      imageQuality: 85,
    );
    if (pickedImage == null) return;

    final imageBytes = await pickedImage.readAsBytes();
    if (!mounted) return;

    final imageError = await _getImageError(imageBytes);
    if (imageError != null) {
      Get.snackbar(
        'Unsupported image',
        'Please choose a JPG, PNG, or another valid photo.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    setState(() {
      if (target == _LicenseTarget.driving) {
        _drivingLicenseImage = imageBytes;
        _drivingLicenseFile = File(pickedImage.path);
      } else {
        _carLicenseImage = imageBytes;
        _carLicenseFile = File(pickedImage.path);
      }
    });
  }

  Future<Object?> _getImageError(Uint8List imageBytes) async {
    Object? imageError;

    await precacheImage(
      MemoryImage(imageBytes),
      context,
      onError: (exception, stackTrace) {
        imageError = exception;
      },
    );

    return imageError;
  }

  void _onNextPressed() {
    if (_drivingLicenseFile == null || _carLicenseFile == null) {
      Get.snackbar(
        'License photos required',
        'Please add driving license and car license photos.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final argument = Get.arguments;
    final reviewData = argument is InstructorReviewData
        ? argument
        : InstructorReviewData.empty();

    Get.toNamed(
      AppRoutes.kInstructorCarDetailsView,
      arguments: reviewData.copyWith(
        drivingLicenseFile: _drivingLicenseFile,
        carLicenseFile: _carLicenseFile,
      ),
    );
  }
}

enum _LicenseTarget { driving, car }
