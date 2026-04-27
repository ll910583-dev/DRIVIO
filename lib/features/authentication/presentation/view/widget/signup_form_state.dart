part of 'signup_form.dart';

class SignupFormState extends State<SignupForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  bool isStudent = true;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<StudentSignupCubit, StudentSignupState>(
          listener: (context, state) {
            if (state.status == StudentSignupStatus.error) {
              showSignupError(state.errorMessage);
            }
          },
        ),
        BlocListener<InstructorSignupCubit, InstructorSignupState>(
          listener: (context, state) {
            if (state.status == InstructorSignupStatus.error) {
              showSignupError(state.errorMessage);
            }
          },
        ),
      ],
      child: BlocBuilder<StudentSignupCubit, StudentSignupState>(
        builder: (context, studentState) {
          return BlocBuilder<InstructorSignupCubit, InstructorSignupState>(
            builder: (context, instructorState) {
              final isLoading =
                  studentState.status == StudentSignupStatus.loading ||
                  instructorState.status == InstructorSignupStatus.loading;

              return RPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const CustomAppBar(text: "sign up"),
                    SizedBox(height: 24.h),
                    RoleToogle(
                      isStudent: isStudent,
                      onChanged: (value) {
                        setState(() => isStudent = value);
                      },
                    ),
                    SizedBox(height: 34.h),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Form(
                          key: formKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Name', style: Styles.textStyle16),
                              SizedBox(height: 8.h),
                              CustomTextFormField(
                                scale: 1,
                                controller: nameController,
                                hintText: 'Full name',
                                textStyle: Styles.textStyle16,
                                prefixIcon: Icons.person_outline,
                                validator: Validators.fullName,
                                keyboardType: TextInputType.name,
                              ),
                              SizedBox(height: 12.h),
                              Text('Email', style: Styles.textStyle16),
                              SizedBox(height: 8.h),
                              CustomTextFormField(
                                scale: 1,
                                controller: emailController,
                                hintText: 'Email',
                                textStyle: Styles.textStyle16,
                                prefixIcon: Icons.email_outlined,
                                validator: Validators.email,
                                keyboardType: TextInputType.emailAddress,
                              ),
                              SizedBox(height: 12.h),
                              Text('Password', style: Styles.textStyle16),
                              SizedBox(height: 8.h),
                              CustomTextFormField(
                                scale: 1,
                                controller: passwordController,
                                hintText: '************',
                                textStyle: Styles.textStyle16,
                                prefixIcon: Icons.lock_outlined,
                                validator: Validators.password,
                                obscureText: obscurePassword,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(
                                      () => obscurePassword = !obscurePassword,
                                    );
                                  },
                                  icon: Icon(
                                    obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: const Color(0xFF1D1C1C),
                                  ),
                                ),
                                keyboardType: TextInputType.visiblePassword,
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                'Confirm Password',
                                style: Styles.textStyle16,
                              ),
                              SizedBox(height: 8.h),
                              CustomTextFormField(
                                scale: 1,
                                controller: confirmPasswordController,
                                hintText: '************',
                                textStyle: Styles.textStyle16,
                                prefixIcon: Icons.lock_outline,
                                validator: (value) =>
                                    Validators.confirmPassword(
                                      value,
                                      passwordController.text,
                                    ),
                                obscureText: obscureConfirmPassword,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(
                                      () => obscureConfirmPassword =
                                          !obscureConfirmPassword,
                                    );
                                  },
                                  icon: Icon(
                                    obscureConfirmPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: const Color(0xFF1D1C1C),
                                  ),
                                ),
                                keyboardType: TextInputType.visiblePassword,
                              ),
                              SizedBox(height: 12.h),
                              Text('Phone', style: Styles.textStyle16),
                              SizedBox(height: 8.h),
                              CustomTextFormField(
                                scale: 1,
                                controller: phoneController,
                                hintText: 'Phone number',
                                textStyle: Styles.textStyle16,
                                prefixIcon: Icons.phone_outlined,
                                validator: Validators.phone,
                                keyboardType: TextInputType.phone,
                              ),
                              SizedBox(height: 57.h),
                              CustomFilledButtom(
                                onPressed: isLoading ? null : onBottomPressed,
                                text: isLoading
                                    ? 'Please wait...'
                                    : isStudent
                                    ? 'Sign Up'
                                    : 'Next',
                                textStyle: Styles.textStyle20,
                                color: kPrimaryColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void showSignupError(String? message) {
    Get.snackbar(
      'Signup failed',
      message ?? 'Something went wrong. Please try again.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void onBottomPressed() {
    final valid = formKey.currentState?.validate() ?? false;
    if (!valid) return;

    if (isStudent) {
      context.read<StudentSignupCubit>().createAccount(
        StudentSignupData(
          fullName: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text,
          phoneNumber: phoneController.text.trim(),
        ),
      );
      return;
    }

    context.read<InstructorSignupCubit>().createAccount(
      InstructorSignupData(
        fullName: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        phoneNumber: phoneController.text.trim(),
      ),
    );
  }
}
