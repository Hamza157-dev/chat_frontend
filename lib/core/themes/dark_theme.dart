import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class DarkTheme {
  static ThemeData build() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      textTheme: AppTextStyles.textTheme,
    );
  }
}