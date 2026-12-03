import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Candy Pop typography: huge lowercase Bricolage Grotesque 800.
TextStyle candy(
  double size, {
  Color color = AppColors.ink,
  FontWeight weight = FontWeight.w800,
  double height = 0.95,
}) {
  return GoogleFonts.bricolageGrotesque(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );
}

ThemeData appTheme() {
  return ThemeData(
    scaffoldBackgroundColor: AppColors.paper,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.cobalt,
      primary: AppColors.cobalt,
    ),
    useMaterial3: true,
  );
}

InputDecoration candyInputDecoration({String hint = ''}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: GoogleFonts.bricolageGrotesque(
      color: Colors.grey.shade500,
      fontWeight: FontWeight.w600,
    ),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.ink, width: 3),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.ink, width: 3),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.cobalt, width: 3),
    ),
  );
}
