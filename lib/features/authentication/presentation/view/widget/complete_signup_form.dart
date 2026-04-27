import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/utils/validators.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/core/widget/custom_text_field.dart';
import 'package:drivio/features/authentication/data/model/social_auth_user.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_state.dart';
import 'package:drivio/features/authentication/presentation/manager/complete_signup_status.dart';
import 'package:drivio/features/authentication/presentation/view/widget/role_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

part 'complete_signup_form_state.dart';

class CompleteSignupForm extends StatefulWidget {
  const CompleteSignupForm({super.key, required this.user});

  final SocialAuthUser user;

  @override
  State<CompleteSignupForm> createState() => CompleteSignupFormState();
}
