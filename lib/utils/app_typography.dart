import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static const String headingFont = 'Poppins';
  static const String bodyFont = 'Inter';

  static TextStyle get h1 => const TextStyle(
        fontFamily: headingFont,
        fontWeight: FontWeight.w600,
        fontSize: 24,
        color: Colors.white,
      );

  static TextStyle get h2 => const TextStyle(
        fontFamily: headingFont,
        fontWeight: FontWeight.w600,
        fontSize: 22,
        color: Colors.white,
      );

  static TextStyle get body => const TextStyle(
        fontFamily: bodyFont,
        fontWeight: FontWeight.w400,
        fontSize: 14,
        color: Color(0xFF9CA3AF),
      );
}
