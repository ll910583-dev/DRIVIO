import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/features/authentication/data/data_source/review_submit_remote_data_source.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_state.dart';
import 'package:drivio/features/authentication/presentation/manager/review_submit_status.dart';
import 'package:drivio/features/authentication/presentation/view/widget/review_confirmation_box.dart';
import 'package:drivio/features/authentication/presentation/view/widget/review_details_card.dart';
import 'package:drivio/features/authentication/presentation/view/widget/review_submit_bottom_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReviewSubmitViewBody extends StatelessWidget {
  const ReviewSubmitViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final argument = Get.arguments;
    final reviewData = argument is InstructorReviewData
        ? argument
        : InstructorReviewData.empty();

    return BlocProvider(
      create: (context) => ReviewSubmitCubit(
        reviewData: reviewData,
        remoteDataSource: ReviewSubmitRemoteDataSource(
          firestore: FirebaseFirestore.instance,
          storage: FirebaseStorage.instance,
        ),
        firebaseAuth: FirebaseAuth.instance,
      ),
      child: BlocConsumer<ReviewSubmitCubit, ReviewSubmitState>(
        listener: (context, state) {
          if (state.status == ReviewSubmitStatus.success) {
            Get.offAllNamed(AppRoutes.kUnderReviewView);
          }

          if (state.status == ReviewSubmitStatus.failure) {
            Get.snackbar(
              'Submit failed',
              state.errorMessage ?? 'Please try again.',
              snackPosition: SnackPosition.BOTTOM,
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<ReviewSubmitCubit>();

          return RPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomAppBar(text: 'Review & Submit'),
                SizedBox(height: 6.h),
                Text(
                  'Review your information before submitting',
                  style: Styles.textStyle16.copyWith(
                    color: const Color(0xFF3B3B3B),
                  ),
                ),
                SizedBox(height: 20.h),
                ReviewDetailsCard(reviewData: state.reviewData),
                SizedBox(height: 23.h),
                ReviewConfirmationBox(
                  isConfirmed: state.isConfirmed,
                  onChanged: cubit.toggleConfirmation,
                ),
                const Spacer(),
                ReviewSubmitBottomBar(
                  isEnabled: state.isConfirmed,
                  isLoading: state.status == ReviewSubmitStatus.submitting,
                  onBack: Get.back,
                  onSubmit: cubit.submitForReview,
                ),
                SizedBox(height: 124.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
