import 'package:flutter/material.dart';
import 'package:islami/core/app_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarThemeData(
      centerTitle: true,
      backgroundColor: AppColors.blackColor,
      iconTheme: IconThemeData(
        color: AppColors.primaryColor,
      ),
    ),
  );
}