import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../utils/styles.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            Get.back();
          },
          child: const FaIcon(FontAwesomeIcons.angleRight, size: 22),
        ),
        SizedBox(width: 10.55.w),

        Text(
          text,
          style: Styles.textStyle22.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
