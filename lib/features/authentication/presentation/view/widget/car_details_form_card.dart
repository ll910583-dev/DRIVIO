import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_car_details_controller.dart';
import 'package:drivio/features/authentication/presentation/manager/transmission_type.dart';
import 'package:drivio/features/authentication/presentation/view/widget/car_selection_field.dart';
import 'package:drivio/features/authentication/presentation/view/widget/car_transmission_toggle.dart';
import 'package:drivio/features/authentication/presentation/view/widget/plate_number_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarDetailsFormCard extends StatelessWidget {
  const CarDetailsFormCard({
    super.key,
    required this.controller,
    required this.plateNumbersController,
    required this.plateLettersController,
  });

  final InstructorCarDetailsController controller;
  final TextEditingController plateNumbersController;
  final TextEditingController plateLettersController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
      decoration: BoxDecoration(
        border: Border.all(color: kPrimaryColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CarSelectionField(
            label: 'Car Brand',
            hintText: 'Toyota',
            value: controller.selectedBrand,
            items: controller.brands,
            enabled: !controller.isLoading,
            onChanged: controller.selectBrand,
          ),
          SizedBox(height: 8.h),
          CarSelectionField(
            label: 'Car Model',
            hintText: 'Corolla',
            value: controller.selectedModel,
            items: controller.models,
            enabled: controller.selectedBrand != null,
            onChanged: controller.selectModel,
          ),
          SizedBox(height: 8.h),
          CarSelectionField(
            label: 'Car Year',
            hintText: '2018',
            value: controller.selectedYear?.toString(),
            items: controller.years.map((year) => year.toString()).toList(),
            onChanged: (value) => controller.selectYear(int.parse(value)),
          ),
          SizedBox(height: 8.h),
          Text('Plate Number', style: Styles.textStyle18),
          SizedBox(height: 8.h),
          PlateNumberField(
            numbersController: plateNumbersController,
            lettersController: plateLettersController,
          ),
          SizedBox(height: 8.h),
          CarSelectionField(
            label: 'Experience years',
            hintText: '2 years',
            value: controller.selectedExperienceYears == null
                ? null
                : '${controller.selectedExperienceYears} years',
            items: controller.experienceYears
                .map((years) => '$years years')
                .toList(),
            onChanged: (value) {
              final years = int.parse(value.split(' ').first);
              controller.selectExperienceYears(years);
            },
          ),
          SizedBox(height: 8.h),
          Text('Transmission', style: Styles.textStyle18),
          SizedBox(height: 10.h),
          CarTransmissionToggle(
            selectedType: controller.transmissionType,
            onChanged: (type) {
              if (type == TransmissionType.manual) {
                controller.selectTransmission(TransmissionType.manual);
              } else {
                controller.selectTransmission(TransmissionType.automatic);
              }
            },
          ),
        ],
      ),
    );
  }
}
