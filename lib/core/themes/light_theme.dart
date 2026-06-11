import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class LightTheme {
  static ThemeData build() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      textTheme: AppTextStyles.textTheme,
    );
  }
}