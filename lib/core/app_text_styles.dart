import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static const whiteBold48 = TextStyle(
    fontSize: 48,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
  );

  static const whiteBold24 = TextStyle(
    fontSize: 24,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    letterSpacing: -1.44, // -3%


  );

  static const whiteBold20 = TextStyle(
    fontSize: 20,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
  );

  static const whiteBold16 = TextStyle(
    fontSize: 16,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
  );

  static const whiteRegular16 = TextStyle(
    fontSize: 16,
    color: AppColors.white,
    fontWeight: FontWeight.normal,
  );

  static const whiteLight16 = TextStyle(
    fontSize: 18,
    color: AppColors.white,
    fontWeight: FontWeight.w300,
  );

  static const whiteUnderline =TextStyle(
  decoration: TextDecoration.underline,
  decorationColor: AppColors.white,
  );
}


