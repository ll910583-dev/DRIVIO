import 'dart:io';
import 'dart:typed_data';

import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/view/widget/identity_photo_picker_box.dart';
import 'package:drivio/features/authentication/presentation/view/widget/instructor_verification_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class InstructorVerificationViewBody extends StatefulWidget {
  const InstructorVerificationViewBody({super.key});

  @override
  State<InstructorVerificationViewBody> createState() =>
      _InstructorVerificationViewBodyState();
}

class _InstructorVerificationViewBodyState
    extends State<InstructorVerificationViewBody> {
  final ImagePicker _imagePicker = ImagePicker();
  Uint8List? _frontSideImage;
  Uint8List? _backSideImage;
  File? _frontSideFile;
  File? _backSideFile;

  @override
  Widget build(BuildContext context) {
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(text: 'Verify your identity'),
          SizedBox(height: 18.h),
          Padding(
            padding: EdgeInsets.only(left: 32.w),
            child: Text(
              'Upload National ID',
              style: Styles.textStyle16.copyWith(
                color: const Color(0xFF3B3B3B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 62.h),
          Row(
            children: [
              Expanded(
                child: IdentityPhotoPickerBox(
                  label: 'Front side',
                  imageBytes: _frontSideImage,
                  onTakePhoto: () => _pickImage(
                    source: ImageSource.camera,
                    side: _IdentitySide.front,
                  ),
                  onUpload: () => _pickImage(
                    source: ImageSource.gallery,
                    side: _IdentitySide.front,
                  ),
                ),
              ),
              SizedBox(width: 22.w),
              Expanded(
                child: IdentityPhotoPickerBox(
                  label: 'Back side',
                  imageBytes: _backSideImage,
                  onTakePhoto: () => _pickImage(
                    source: ImageSource.camera,
                    side: _IdentitySide.back,
                  ),
                  onUpload: () => _pickImage(
                    source: ImageSource.gallery,
                    side: _IdentitySide.back,
                  ),
                ),
              ),
            ],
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
    required _IdentitySide side,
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
      if (side == _IdentitySide.front) {
        _frontSideImage = imageBytes;
        _frontSideFile = File(pickedImage.path);
      } else {
        _backSideImage = imageBytes;
        _backSideFile = File(pickedImage.path);
      }
    });
  }

  void _onNextPressed() {
    if (_frontSideFile == null || _backSideFile == null) {
      Get.snackbar(
        'National ID required',
        'Please add front and back side photos.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final argument = Get.arguments;
    final reviewData = argument is InstructorReviewData
        ? argument
        : InstructorReviewData.empty();

    Get.toNamed(
      AppRoutes.kDrivingLicenseDetailsView,
      arguments: reviewData.copyWith(
        nationalIdFrontFile: _frontSideFile,
        nationalIdBackFile: _backSideFile,
      ),
    );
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
}

enum _IdentitySide { front, back }
