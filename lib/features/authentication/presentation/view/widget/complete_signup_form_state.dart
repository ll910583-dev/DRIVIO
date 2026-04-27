part of 'complete_signup_form.dart';

class CompleteSignupFormState extends State<CompleteSignupForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  final TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.user.displayName);
    emailController = TextEditingController(text: widget.user.email);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompleteSignupCubit, CompleteSignupState>(
      listener: (context, state) {
        if (state.status == CompleteSignupStatus.error) {
          Get.snackbar(
            'Signup failed',
            state.errorMessage ?? 'Please try again.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<CompleteSignupCubit>();

        return RPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const CustomAppBar(text: 'Complete Signup'),
                SizedBox(height: 24.h),
                RoleToogle(
                  isStudent: state.isStudent,
                  onChanged: cubit.changeRole,
                ),
                SizedBox(height: 34.h),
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
                CustomTextFormField(
                  scale: 1,
                  controller: phoneController,
                  hintText: 'Phone number',
                  textStyle: Styles.textStyle16,
                  prefixIcon: Icons.phone_outlined,
                  validator: Validators.phone,
                  keyboardType: TextInputType.phone,
                ),
                const Spacer(),
                CustomFilledButtom(
                  onPressed: state.status == CompleteSignupStatus.loading
                      ? null
                      : () {
                          final valid =
                              formKey.currentState?.validate() ?? false;
                          if (!valid) return;
                          cubit.submit(
                            fullName: nameController.text.trim(),
                            email: emailController.text.trim(),
                            phoneNumber: phoneController.text.trim(),
                          );
                        },
                  text: state.status == CompleteSignupStatus.loading
                      ? 'Loading...'
                      : state.isStudent
                      ? 'Complete Signup'
                      : 'Next',
                  textStyle: Styles.textStyle20,
                  color: kPrimaryColor,
                ),
                SizedBox(height: 80.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
