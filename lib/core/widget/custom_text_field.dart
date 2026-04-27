import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.scale,
    required this.controller,
    required this.hintText,
    required this.textStyle,
    required this.prefixIcon,
    this.suffixIcon,
    required this.keyboardType,
    this.obscureText = false,
    required this.validator,
  });

  final double scale;
  final TextEditingController controller;
  final String hintText;
  final TextStyle textStyle;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: textStyle,
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: const Color(0xFFEBEBEB),
          hintText: hintText,
          hintStyle: textStyle,
          prefixIcon: RPadding(
            padding: const EdgeInsets.only(left: 12, right: 8),
            child: Icon(prefixIcon, size: 22, color: const Color(0xFF1D1C1C)),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 44.w,
            minHeight: 44.h,
          ),
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 10.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFF121212), width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFF121212), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Color(0xFF121212), width: 1),
          ),
        ),
      ),
    );
  }
}
