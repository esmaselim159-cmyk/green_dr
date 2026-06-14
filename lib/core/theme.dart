import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryGreen = Color(0xFF2D6A4F);
  static const Color lightGreen = Color(0xFF52B788);
  static const Color errorRed = Color(0xFFE57373);

  // Structural application palette bounds reserved for standard light color spaces
  static const Color bgLight = Color(0xFFFAFDF7);
  static const Color surfaceLight = Color(0xFFF1F8E9);
  static const Color textMainLight = Color(0xFF2D6A4F);
  static const Color textGreyLight = Color(0xFF9E9E9E);

  // Structural application palette bounds reserved for inverted low-light dark color spaces
  static const Color bgDark = Color(0xFF121B16);
  static const Color surfaceDark = Color(0xFF1A261F);
  static const Color textMainDark = Color(0xFFE8F5E9);
  static const Color textGreyDark = Color(0xFF757575);
}

class AppTheme {
  // Configures the global structural look, topography styles, and material schemas for light viewports
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.bgLight,

      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryGreen,
        secondary: AppColors.lightGreen,
        surface: AppColors.surfaceLight,
        error: AppColors.errorRed,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.primaryGreen),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryGreen,
          height: 1.2,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryGreen,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
        bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
      ),
    );
  }

  // Configures the global structural look, topography styles, and material schemas for dark viewports
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgDark,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.lightGreen,
        secondary: AppColors.primaryGreen,
        surface: AppColors.surfaceDark,
        error: AppColors.errorRed,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.lightGreen),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppColors.textMainDark,
          height: 1.2,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.lightGreen,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: AppColors.textMainDark),
        bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
      ),
    );
  }
}