part of 'instructor_car_details_view_body.dart';

class InstructorCarDetailsViewBodyState
    extends State<InstructorCarDetailsViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController plateNumbersController = TextEditingController();
  final TextEditingController plateLettersController = TextEditingController();
  late final InstructorCarDetailsController controller;

  @override
  void initState() {
    super.initState();
    controller = InstructorCarDetailsController(
      localDataSource: const CarDetailsLocalDataSource(),
    )..loadCars();
    plateNumbersController.addListener(refreshPlateState);
    plateLettersController.addListener(refreshPlateState);
  }

  @override
  void dispose() {
    plateNumbersController.removeListener(refreshPlateState);
    plateLettersController.removeListener(refreshPlateState);
    plateNumbersController.dispose();
    plateLettersController.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomAppBar(text: 'Car Details'),
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsets.only(left: 32.w),
                    child: Text(
                      'Submit your vehicle information',
                      style: Styles.textStyle18.copyWith(
                        color: const Color(0xFF3B3B3B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  CarDetailsFormCard(
                    controller: controller,
                    plateNumbersController: plateNumbersController,
                    plateLettersController: plateLettersController,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Upload car photo',
                    style: Styles.textStyle20.copyWith(
                      color: const Color(0xFF1D1C1C),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CarPhotoUploadBox(
                    imageBytes: controller.carPhotoBytes,
                    onUpload: controller.pickCarPhoto,
                  ),
                  SizedBox(height: 20.h),
                  InstructorVerificationBottomBar(
                    onBack: Get.back,
                    onNext: isNextEnabled ? onNextPressed : null,
                  ),
                  SizedBox(height: 80.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool get isPlateNumberValid {
    return EgyptianPlateNumberRules.validateNumbers(
              plateNumbersController.text,
            ) ==
            null &&
        EgyptianPlateNumberRules.validateLetters(plateLettersController.text) ==
            null;
  }

  bool get isNextEnabled {
    return isPlateNumberValid && controller.hasRequiredSelections;
  }

  void refreshPlateState() {
    setState(() {});
  }

  void onNextPressed() {
    final isFormValid = formKey.currentState?.validate() ?? false;
    if (!isFormValid) return;

    if (!controller.hasRequiredSelections) {
      Get.snackbar(
        'Car details required',
        'Please complete all car details and upload a car photo.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: kPrimaryColor,
        colorText: Colors.white,
      );
      return;
    }

    final argument = Get.arguments;
    final reviewData = argument is InstructorReviewData
        ? argument
        : InstructorReviewData.empty();

    Get.toNamed(
      AppRoutes.kReviewSubmitView,
      arguments: reviewData.copyWith(
        carBrand: controller.selectedBrand,
        carModel: controller.selectedModel,
        carYear: controller.selectedYear,
        plateNumber: EgyptianPlateNumberRules.formatPlateNumber(
          numbers: plateNumbersController.text,
          letters: plateLettersController.text,
        ),
        experienceYears: controller.selectedExperienceYears,
        transmission: controller.transmissionType,
        carPhotoFile: controller.carPhotoFile,
        carPhotoBytes: controller.carPhotoBytes,
      ),
    );
  }
}
