import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_quotes/core/theme/app_colors.dart';

class AppTextTheme {
  AppTextTheme._();

  static final Color _defTextColor = AppColors.navyBlue;
  static TextTheme lightTextTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 57.sp,
      fontWeight: FontWeight.w800,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    displayMedium: TextStyle(
      fontSize: 45.sp,
      fontWeight: FontWeight.w800,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    displaySmall: TextStyle(
      fontSize: 36.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    headlineLarge: TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    headlineMedium: TextStyle(
      fontSize: 28.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    headlineSmall: TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    titleLarge: TextStyle(
      fontSize: 22.sp,
      fontWeight: FontWeight.w500,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    titleMedium: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    titleSmall: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    bodyLarge: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    bodyMedium: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    bodySmall: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      overflow: TextOverflow.ellipsis,
      color: _defTextColor,
    ),

    labelLarge: TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: Colors.white,
    ),

    labelMedium: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: Colors.white,
    ),

    labelSmall: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis,
      color: Colors.white,
    ),
  ).apply(fontFamily: "Poppins");

  static TextTheme darkTextTheme = lightTextTheme.apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  );
}
