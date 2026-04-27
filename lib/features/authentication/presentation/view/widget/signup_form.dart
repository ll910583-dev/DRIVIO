import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/utils/validators.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/core/widget/custom_text_field.dart';
import 'package:drivio/features/authentication/data/model/instructor_signup_data.dart';
import 'package:drivio/features/authentication/data/model/student_signup_data.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/instructor_signup_status.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/student_signup_status.dart';
import 'package:drivio/features/authentication/presentation/view/widget/role_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

part 'signup_form_state.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => SignupFormState();
}
