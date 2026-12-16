import 'package:flutter/material.dart';

/// لوحة الألوان الخام للتطبيق (Brand + Light + Dark).
/// الشاشات ما لازم تقرر الألوان بـ if (isDark) — الأفضل تقرأ من context.appColors.
class AppColors {
  AppColors._();

  // Brand colors
  static const Color primary = Color(0xFF222D52);
  static const Color primaryLight = Color(0xFF3A4B82);
  static const Color secondary = Color(0xFFDADADA);
  static const Color text = Color(0xFF4CAAFC);

  // Neutral & semantic
  static const Color white = Color(0xFFFFFFFF);
  static const Color ofwhite = Color(0xFFF8F9FA);
  static const Color black = Color(0xFF000000);
  static const Color red = Color(0xFFD10007);
  static const Color success = Color(0xFF1F7A3E);
  static const Color warning = Color(0xFFD9822B);

  // Light surface tokens
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightInputFill = Color(0xFFF3F4F5);
  static const Color lightBorder = Color(0xFFDADADA);
  static const Color lightTextPrimary = Color(0xFF111418);
  static const Color lightTextSecondary = Color(0xFF6B7280);

  // Dark surface tokens
  static const Color darkBackground = Color(0xFF121622);
  static const Color darkSurface = Color(0xFF1C2233);
  static const Color darkInputFill = Color(0xFF252D42);
  static const Color darkBorder = Color(0xFF2E3852);
  static const Color darkTextPrimary = Color(0xFFF5F7FA);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
}
