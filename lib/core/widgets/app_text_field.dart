import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? labelText;
  final String? hintText;
  final TextStyle? labelStyle;
  final TextStyle? floatingLabelStyle;
  final TextStyle? hintStyle;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final Widget? suffixIcon;
  final double borderRadius;
  final double focusedBorderRadius;
  final Color enabledBorderColor;
  final Color focusedBorderColor;
  final Color? cursorColor;
  final EdgeInsetsGeometry? contentPadding;
  final bool filled;
  final Color? fillColor;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.labelText,
    this.hintText,
    this.labelStyle,
    this.floatingLabelStyle,
    this.hintStyle,
    this.floatingLabelBehavior,
    this.suffixIcon,
    this.borderRadius = 8,
    this.focusedBorderRadius = 8,
    this.enabledBorderColor = AppColors.borderGrey,
    this.focusedBorderColor = AppColors.borderGrey,
    this.cursorColor,
    this.contentPadding,
    this.filled = false,
    this.fillColor,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      cursorColor: cursorColor,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        labelStyle: labelStyle,
        floatingLabelStyle: floatingLabelStyle,
        floatingLabelBehavior: floatingLabelBehavior,
        hintStyle: hintStyle,
        suffixIcon: suffixIcon,
        filled: filled,
        fillColor: fillColor,
        contentPadding: contentPadding,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: enabledBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: enabledBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(focusedBorderRadius),
          borderSide: BorderSide(color: focusedBorderColor),
        ),
      ),
    );
  }
}
