import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/features/authentication/data/model/instructor_review_data.dart';
import 'package:drivio/features/authentication/data/data_source/car_details_local_data_source.dart';
import 'package:drivio/features/authentication/domain/egyptian_plate_number_rules.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_car_details_controller.dart';
import 'package:drivio/features/authentication/presentation/view/widget/car_details_form_card.dart';
import 'package:drivio/features/authentication/presentation/view/widget/car_photo_upload_box.dart';
import 'package:drivio/features/authentication/presentation/view/widget/instructor_verification_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

part 'instructor_car_details_view_body_state.dart';

class InstructorCarDetailsViewBody extends StatefulWidget {
  const InstructorCarDetailsViewBody({super.key});

  @override
  State<InstructorCarDetailsViewBody> createState() =>
      InstructorCarDetailsViewBodyState();
}
