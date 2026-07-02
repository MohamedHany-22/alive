import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_style.dart';

class AppButtonStyle {
  AppButtonStyle._();

  static ButtonStyle primary = ElevatedButton.styleFrom(
    elevation: 0,
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.white,

    minimumSize: const Size(double.infinity, 58),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),

    textStyle: AppTextStyle.button,
  );

  static ButtonStyle social = OutlinedButton.styleFrom(
    elevation: 0,

    backgroundColor: AppColors.white,

    minimumSize: const Size(double.infinity, 58),

    side: const BorderSide(
      color: AppColors.border,
      width: 1,
    ),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),

    textStyle: AppTextStyle.body,
  );
}