import 'package:drivio/core/utils/app_router.dart';
import 'package:drivio/core/utils/assets.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/utils/validators.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/core/widget/custom_text_buttom.dart';
import 'package:drivio/core/widget/custom_text_field.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_state.dart';
import 'package:drivio/features/authentication/presentation/manager/auth_status.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_state.dart';
import 'package:drivio/features/authentication/presentation/manager/sign_in_status.dart';
import 'package:drivio/features/authentication/presentation/view/widget/custom_continue_buttom.dart';
import 'package:drivio/features/authentication/presentation/view/widget/terms_privacy_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

part 'signin_form_state.dart';

class SigninForm extends StatefulWidget {
  const SigninForm({super.key});

  @override
  State<SigninForm> createState() => SigninFormState();
}
