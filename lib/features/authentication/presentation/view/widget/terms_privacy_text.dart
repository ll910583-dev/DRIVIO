import 'package:drivio/core/utils/styles.dart';
import 'package:drivio/core/widget/custom_text_buttom.dart';
import 'package:flutter/material.dart';

class TermsAndPrivacyText extends StatelessWidget {
  const TermsAndPrivacyText({
    super.key,
    required this.isChecked,
    required this.onChanged,
  });

  final bool isChecked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Joining our app means you agree with our',
          style: Styles.textStyle16.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextButtom(
              text: 'Terms of use',
              onTap: () {},
              style: Styles.textStyle16.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            Text(
              ' and ',
              style: Styles.textStyle16.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            CustomTextButtom(
              text: 'Privacy Policy',
              onTap: () {},
              style: Styles.textStyle16.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            Checkbox(
              activeColor: Colors.blue,
              visualDensity: const VisualDensity(vertical: -4),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: isChecked,
              onChanged: (value) {
                onChanged(value ?? false);
              },
            ),
          ],
        ),
      ],
    );
  }
}
