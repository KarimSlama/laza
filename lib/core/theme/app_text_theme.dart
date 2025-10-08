import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTextTheme {
  AppTextTheme._();

  /// Customizable Light Text Theme
  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: GoogleFonts.inter(
      fontSize: 32.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.black,
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 24.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.black,
    ),
    headlineSmall: GoogleFonts.inter(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.black,
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 22.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.black,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.black,
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.black,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.black,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.black,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.grey,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.black,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 12.sp,
      fontWeight: FontWeight.normal,
      color: AppColors.grey,
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 10.sp,
      fontWeight: FontWeight.normal,
      color: AppColors.grey,
    ),
  );

  /// Customizable Dark Text Theme
  static TextTheme darkTextTheme = TextTheme(
    headlineLarge: GoogleFonts.inter(
      fontSize: 32.sp,
      fontWeight: FontWeight.bold,
      color: AppColors.white,
    ),
    headlineMedium: GoogleFonts.inter(
      fontSize: 24.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
    headlineSmall: GoogleFonts.inter(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 22.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.white,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.white,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.white,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.white,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.grey,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.white,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 12.sp,
      fontWeight: FontWeight.normal,
      color: AppColors.grey,
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 10.sp,
      fontWeight: FontWeight.normal,
      color: AppColors.grey,
    ),
  );
}
