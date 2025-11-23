import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.neonGreen,
        secondary: AppColors.neonBlue,
        background: AppColors.background,
      ),
      textTheme: base.textTheme.copyWith(
        headlineLarge: AppTypography.h1,
        titleLarge: AppTypography.h2,
        bodyMedium: AppTypography.body,
      ),
      useMaterial3: true,
    );
  }
}
