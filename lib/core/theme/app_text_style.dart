import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyle {
  AppTextStyle._();

  static final TextStyle headline = GoogleFonts.poppins(
    fontSize: 42,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
    height: 1.1,
  );

  static final TextStyle title = GoogleFonts.poppins(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static final TextStyle body = GoogleFonts.poppins(
    fontSize: 18,
    color: AppColors.black,
  );

  static final TextStyle subtitle = GoogleFonts.poppins(
    fontSize: 14,
    color: AppColors.grey.withValues(alpha: 0.8),
    height: 1.4,
  );

  static final TextStyle label = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.grey,
  );

  static final TextStyle hint = GoogleFonts.poppins(
    fontSize: 18,
    color: AppColors.hint,
  );

  static final TextStyle button = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static final TextStyle link = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );
  static final TextStyle streamName = GoogleFonts.poppins(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static final TextStyle viewerCount = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static final TextStyle followButton = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static final TextStyle countryFlag = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

}