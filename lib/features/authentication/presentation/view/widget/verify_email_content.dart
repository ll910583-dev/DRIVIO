import 'package:drivio/constants.dart';
import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_appbar.dart';
import 'package:drivio/core/widget/custom_filled_buttom.dart';
import 'package:drivio/core/widget/custom_text_buttom.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_cubit.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_state.dart';
import 'package:drivio/features/authentication/presentation/manager/email_verification_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VerifyEmailContent extends StatelessWidget {
  const VerifyEmailContent({super.key});

  @override
  Widget build(BuildContext context) {
    final argument = Get.arguments;
    final cubit = context.read<EmailVerificationCubit>();
    final email = argument is String ? argument : cubit.currentUserEmail;

    return BlocConsumer<EmailVerificationCubit, EmailVerificationState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == EmailVerificationStatus.error ||
            state.status == EmailVerificationStatus.notVerified) {
          Get.snackbar(
            'Verification failed',
            state.errorMessage ?? 'Something went wrong. Please try again.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }

        if (state.status == EmailVerificationStatus.emailSent) {
          Get.snackbar(
            'Email sent',
            state.successMessage ?? 'Please check your inbox.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      },
      builder: (context, state) {
        final isLoading =
            state.status == EmailVerificationStatus.sendingEmail ||
            state.status == EmailVerificationStatus.verifying;

        return RPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(text: 'Verify email'),
              SizedBox(height: 34.h),
              Text(
                'Check your email',
                style: Styles.textStyle20.copyWith(
                  color: const Color(0xFF1D1C1C),
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'We sent a verification link to\n$email',
                style: Styles.textStyle16.copyWith(
                  color: const Color(0xFF3B3B3B),
                ),
              ),
              SizedBox(height: 36.h),
              Text(
                'Open the link from your inbox, then return here and tap the button below.',
                style: Styles.textStyle16.copyWith(
                  color: const Color(0xFF3B3B3B),
                ),
              ),
              const Spacer(),
              CustomFilledButtom(
                onPressed: isLoading ? null : cubit.verifyEmail,
                text: isLoading ? 'Please wait...' : 'I verified my email',
                textStyle: Styles.textStyle20.copyWith(
                  color: const Color(0xFFE5E2E2),
                ),
                color: kPrimaryColor,
              ),
              SizedBox(height: 14.h),
              Center(
                child: CustomTextButtom(
                  text: state.canResend
                      ? 'Resend verification email'
                      : 'Resend in ${state.cooldownSeconds}s',
                  onTap: isLoading || !state.canResend
                      ? null
                      : cubit.resendVerificationEmail,
                  style: Styles.textStyle16.copyWith(
                    color: state.canResend
                        ? kPrimaryColor
                        : const Color(0xFF8A8A8A),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 80.h),
            ],
          ),
        );
      },
    );
  }
}
