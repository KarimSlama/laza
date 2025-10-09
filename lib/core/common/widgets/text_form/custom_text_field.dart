import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../helper/helper_functions.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final String? hintText;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onPasswordToggle;
  final String? Function(String?)? validator;
  final bool showValidIcon;
  final String? passwordStrength;
  final Color? passwordStrengthColor, fillColor;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final TextAlign textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final bool isSuffixExist, isBorderEnabled;
  final Widget? prefixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    this.label,
    required this.hintText,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onPasswordToggle,
    this.validator,
    this.showValidIcon = false,
    this.passwordStrength,
    this.passwordStrengthColor,
    this.keyboardType,
    this.onChanged,
    this.inputFormatters,
    this.textAlign = TextAlign.start,
    this.autofillHints,
    this.fillColor,
    this.isSuffixExist = false,
    this.prefixIcon,
    this.isBorderEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        if (label != null && label!.isNotEmpty)
          Text(
            label!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),

        // Text Field
        TextFormField(
          controller: controller,
          obscureText: isPassword && !isPasswordVisible,
          textAlign: textAlign,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          autofillHints: autofillHints,
          onChanged: onChanged,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[400],
                  fontWeight: FontWeight.normal,
                ),
            fillColor: fillColor ??
                (AppHelperFunctions.isDark(context)
                    ? AppColors.black
                    : Colors.grey[100]),
            filled: true,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: isBorderEnabled
                  ? BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 2.w,
                    )
                  : BorderSide.none,
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 1.5.w),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 2.w),
            ),
            prefixIcon: prefixIcon,
            suffixIcon: isSuffixExist
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Password Strength Indicator
                      if (isPassword &&
                          passwordStrength != null &&
                          passwordStrength!.isNotEmpty)
                        Padding(
                          padding: EdgeInsetsDirectional.only(end: 8.w),
                          child: Text(
                            passwordStrength!,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: passwordStrengthColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ),

                      // Valid Check Icon
                      if (showValidIcon && !isPassword)
                        Padding(
                          padding: EdgeInsetsDirectional.only(end: 12.w),
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20.sp,
                          ),
                        ),

                      // Password Toggle Icon
                      if (isPassword)
                        IconButton(
                          onPressed: onPasswordToggle,
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Colors.grey[400],
                            size: 20.sp,
                          ),
                        ),
                    ],
                  )
                : null,
          ),
          validator: validator,
        ),
      ],
    );
  }
}
