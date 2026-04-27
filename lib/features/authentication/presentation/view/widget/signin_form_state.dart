part of 'signin_form.dart';

class SigninFormState extends State<SigninForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool obscureText = true;
  bool hasAcceptedTerms = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SignInCubit, SignInState>(
          listener: (context, state) {
            if (state.status == SignInStatus.error) {
              Get.snackbar(
                'Sign in failed',
                state.errorMessage ?? 'Something went wrong. Please try again.',
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          },
        ),
        BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.error) {
              Get.snackbar(
                'Sign in failed',
                state.errorMessage ?? 'Something went wrong. Please try again.',
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          },
        ),
      ],
      child: BlocBuilder<SignInCubit, SignInState>(
        builder: (context, signInState) {
          return BlocBuilder<AuthCubit, AuthState>(
            builder: (context, authState) {
              final isLoading =
                  signInState.status == SignInStatus.loading ||
                  authState.status == AuthStatus.loading;

              return RPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      const CustomAppBar(text: "sign in"),
                      SizedBox(height: 26.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Email", style: Styles.textStyle16),
                      ),
                      SizedBox(height: 8.h),
                      CustomTextFormField(
                        scale: 1,
                        controller: emailController,
                        validator: Validators.email,
                        hintText: "Email",
                        textStyle: Styles.textStyle16,
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 12.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Password", style: Styles.textStyle16),
                      ),
                      SizedBox(height: 8.h),
                      CustomTextFormField(
                        scale: 1,
                        controller: passwordController,
                        validator: Validators.password,
                        hintText: "************",
                        textStyle: Styles.textStyle16,
                        prefixIcon: Icons.lock_outlined,
                        obscureText: obscureText,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() => obscureText = !obscureText);
                          },
                          icon: Icon(
                            obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFF1D1C1C),
                          ),
                        ),
                        keyboardType: TextInputType.visiblePassword,
                      ),
                      SizedBox(height: 57.h),
                      CustomFilledButtom(
                        onPressed: isLoading ? null : onEmailSignInPressed,
                        text: isLoading ? 'Please wait...' : 'Sign in',
                        textStyle: Styles.textStyle20,
                        color: const Color(0xff312C2C),
                      ),
                      RPadding(
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        child: CustomTextButtom(
                          text: "Forgot password?",
                          onTap: () {},
                          style: Styles.textStyle14,
                        ),
                      ),
                      Text("or", style: Styles.textStyle14),
                      SizedBox(height: 8.h),
                      CustomContinueButtom(
                        onPressed: isLoading ? null : onGoogleSignInPressed,
                        text: isLoading
                            ? 'Please wait...'
                            : 'Continue with Google',
                        logo: AssetsData.googleLogo,
                      ),
                      SizedBox(height: 22.h),
                      CustomTextButtom(
                        text: "Don't have an account?",
                        onTap: () {},
                        style: Styles.textStyle18.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      CustomTextButtom(
                        text: 'Sign up',
                        onTap: () {
                          Get.toNamed(AppRoutes.kSignupView);
                        },
                        style: Styles.textStyle18.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 36.h),
                      TermsAndPrivacyText(
                        isChecked: hasAcceptedTerms,
                        onChanged: (value) {
                          setState(() => hasAcceptedTerms = value);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void onEmailSignInPressed() {
    if (!ensureTermsAccepted()) return;

    final valid = formKey.currentState?.validate() ?? false;
    if (!valid) return;

    context.read<SignInCubit>().signInWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
  }

  void onGoogleSignInPressed() {
    if (!ensureTermsAccepted()) return;
    context.read<AuthCubit>().signInWithGoogle();
  }

  bool ensureTermsAccepted() {
    if (hasAcceptedTerms) return true;

    Get.snackbar(
      'Terms required',
      'Please accept the terms and privacy policy to continue.',
      snackPosition: SnackPosition.BOTTOM,
    );
    return false;
  }
}
