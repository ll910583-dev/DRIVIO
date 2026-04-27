import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/features/authentication/domain/egyptian_plate_number_rules.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlateNumberField extends StatelessWidget {
  const PlateNumberField({
    super.key,
    required this.numbersController,
    required this.lettersController,
  });

  final TextEditingController numbersController;
  final TextEditingController lettersController;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextFormField(
            controller: numbersController,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            inputFormatters: EgyptianPlateNumberRules.numberInputFormatters,
            validator: EgyptianPlateNumberRules.validateNumbers,
            decoration: buildInputDecoration(
              labelText: 'Numbers',
              hintText: '1234',
            ),
            style: Styles.textStyle18.copyWith(fontFamily: 'Cairo'),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              controller: lettersController,
              keyboardType: TextInputType.text,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              inputFormatters: EgyptianPlateNumberRules.letterInputFormatters,
              validator: EgyptianPlateNumberRules.validateLetters,
              decoration: buildInputDecoration(
                labelText: 'Letters',
                hintText: '\u0628 \u062C \u062F',
              ),
              style: Styles.textStyle18.copyWith(fontFamily: 'Cairo'),
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration buildInputDecoration({
    required String labelText,
    required String hintText,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      filled: true,
      fillColor: const Color(0xFFEDE9E9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Color(0xFF4A4A4A)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Color(0xFF4A4A4A)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Color(0xFF35739F), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}
