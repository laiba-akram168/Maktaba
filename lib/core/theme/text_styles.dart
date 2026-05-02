import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // Amiri (Arabic + display headings)
  static TextStyle amiri(double size, Color color,
          {FontWeight weight = FontWeight.w400, double height = 1.4}) =>
      TextStyle(
          fontFamily: 'Amiri',
          fontSize: size,
          color: color,
          fontWeight: weight,
          height: height);

  static TextStyle amiriArabic(double size, Color color) => TextStyle(
      fontFamily: 'Amiri',
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w700,
      height: 2.0);

  // DM Sans (UI body text)
  static TextStyle body(double size, Color color,
          {FontWeight weight = FontWeight.w400}) =>
      GoogleFonts.dmSans(fontSize: size, color: color, fontWeight: weight);

  // Presets
  static TextStyle get splashBismillah => amiriArabic(18, AppColors.goldLight);
  static TextStyle get splashLogo =>
      amiri(42, Colors.white, weight: FontWeight.w700);
  static TextStyle get splashTagline => body(11, AppColors.muted);

  static TextStyle get headingLg =>
      amiri(28, AppColors.ink, weight: FontWeight.w700);
  static TextStyle get headingMd =>
      amiri(22, AppColors.ink, weight: FontWeight.w700);
  static TextStyle get headingSm =>
      amiri(18, AppColors.ink, weight: FontWeight.w700);
  static TextStyle get bodyMd => body(14, AppColors.ink);
  static TextStyle get bodySm => body(13, AppColors.muted);
  static TextStyle get label => body(11, AppColors.muted);
  static TextStyle get chip => body(11, AppColors.muted);
  static TextStyle get ayahArabic => amiriArabic(24, AppColors.ink);
}
