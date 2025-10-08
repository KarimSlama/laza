import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

ThemeData themeDark = ThemeData(
  scaffoldBackgroundColor: AppColors.black,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.blue,
    error: AppColors.red,
    onPrimary: AppColors.white,
    onSecondary: AppColors.white,
    onSurface: AppColors.white,
    onError: AppColors.white,
    surface: Color(0xff2A2C2E),
    brightness: Brightness.dark,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.black,
    elevation: 0.0,
    titleTextStyle: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
    ),
    actionsIconTheme: IconThemeData(
      color: AppColors.white,
      size: 26.sp,
    ),
    toolbarTextStyle: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 14.sp,
    ),
    iconTheme: IconThemeData(
      color: AppColors.white,
    ),
  ),
  iconTheme: IconThemeData(
    color: AppColors.white,
  ),
  textTheme: TextTheme(
    bodyLarge: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
    ),
    bodySmall: GoogleFonts.manrope(
      color: AppColors.grey,
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
    ),
    titleLarge: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 22.sp,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 18.sp,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: GoogleFonts.manrope(
      color: AppColors.white,
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
    ),
  ),
  
  primaryColor: AppColors.primary,
  
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      textStyle: GoogleFonts.manrope(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      elevation: 0,
      padding: EdgeInsets.symmetric(horizontal: 24.r, vertical: 14.r),
    ),
  ),
  
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: BorderSide(color: AppColors.primary, width: 1.5.w),
      textStyle: GoogleFonts.manrope(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.r, vertical: 14.r),
    ),
  ),
  
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      textStyle: GoogleFonts.manrope(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  // Input Fields
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xff2A2C2E),
    contentPadding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 14.r),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.grey.withValues(alpha: .3)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.grey.withValues(alpha: .3)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.primary, width: 1.5.w),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red, width: 1.5.w),
    ),
    labelStyle: GoogleFonts.manrope(
      color: AppColors.grey,
      fontSize: 14.sp,
    ),
    hintStyle: GoogleFonts.manrope(
      color: AppColors.grey,
      fontSize: 14.sp,
    ),
  ),
  
  // Card Theme
  cardTheme: CardTheme(
    color: Color(0xff2A2C2E),
    elevation: 2.sp,
    shadowColor: Colors.black.withValues(alpha: .3),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.r),
    ),
  ),
  
  // Divider
  dividerTheme: DividerThemeData(
    color: AppColors.grey.withValues(alpha: .2),
    thickness: 1.w,
  ),
  
  // Bottom Navigation Bar
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.black,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.grey,
    selectedLabelStyle: GoogleFonts.manrope(
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
    ),
    unselectedLabelStyle: GoogleFonts.manrope(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
    ),
  ),
);