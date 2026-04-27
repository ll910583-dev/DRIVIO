import 'package:drivio/constants.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/presentation/view/widget/review_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewDetailsCard extends StatelessWidget {
  const ReviewDetailsCard({super.key, required this.reviewData});

  final InstructorReviewData reviewData;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      decoration: BoxDecoration(
        border: Border.all(color: kPrimaryColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReviewInfoRow(label: 'Full Name:', value: reviewData.fullName),
          ReviewInfoRow(label: 'Email:', value: reviewData.email),
          ReviewInfoRow(label: 'Phone Number:', value: reviewData.phoneNumber),
          ReviewInfoRow(label: 'Car Brand:', value: reviewData.carBrand),
          ReviewInfoRow(label: 'Car Model:', value: reviewData.carModel),
          ReviewInfoRow(
            label: 'Car Year:',
            value: reviewData.carYear == 0 ? '' : reviewData.carYear.toString(),
          ),
          ReviewInfoRow(label: 'Plate Number:', value: reviewData.plateNumber),
          ReviewInfoRow(
            label: 'Experience Years:',
            value: reviewData.experienceYears == 0
                ? ''
                : reviewData.experienceYears.toString(),
          ),
          ReviewInfoRow(
            label: 'Transmission:',
            value: reviewData.transmission.name,
          ),
        ],
      ),
    );
  }
}
