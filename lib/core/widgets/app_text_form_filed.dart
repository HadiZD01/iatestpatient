import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class AppTextFormFiled extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon; 
  final bool? obscureText;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? hintStyle;
  final TextStyle? inputTextStyle;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final Function(String)? validator;
  final Function(String)? onChanged; 
  final bool? readOnly;
  final String? initVal;

  const AppTextFormFiled({
    super.key,
    this.contentPadding,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText,
    this.focusedBorder,
    this.enabledBorder,
    this.hintStyle,
    this.inputTextStyle,
    this.backgroundColor,
    this.controller,
    required this.validator,
    this.onChanged, 
    this.readOnly = false,
    this.initVal,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initVal,
      readOnly: readOnly ?? false,
      controller: controller,
      obscureText: obscureText ?? false,
      onChanged: onChanged, 
      decoration: InputDecoration(
        filled: true, 
        fillColor: backgroundColor ?? ColorsApp.morelighgray,
        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.3),
          borderRadius: BorderRadius.circular(16.r),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.3),
          borderRadius: BorderRadius.circular(16.r),
        ),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: const BorderSide(color: ColorsApp.mainblue, width: 1.3),
            ),
        enabledBorder: enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: const BorderSide(color: ColorsApp.LigherGray, width: 1.3),
            ),
        hintStyle: hintStyle ?? TextStyles.font14GrayMedium,
        hintText: hintText,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
      style: inputTextStyle ?? TextStyles.font13GrayRegular,
      validator: (value) {
        return validator!(value!);
      },
    );
  }
}