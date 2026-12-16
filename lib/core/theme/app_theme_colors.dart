import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// ThemeExtension مخصص للألوان الدلالية (Semantic Colors).
/// الفكرة: بدل ما تكتب بكل شاشة `isDark ? Colors.white : Colors.black`،
/// بتكتب ببساطة `context.appColors.textPrimary` وفلاتر بيبدّل اللون تلقائياً مع الثيم.
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.background,
    required this.backgroundSoft,
    required this.surface,
    required this.card,
    required this.inputFill,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.divider,
    required this.shadow,
    required this.accent,
    required this.chipUnselected,
  });

  final Color background;

  /// خلفية الشاشات الرمادية الفاتحة (الرئيسية، المحفوظات، الرسائل). بالداكن هي نفس background.
  final Color backgroundSoft;
  final Color surface;
  final Color card;
  final Color inputFill;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color divider;
  final Color shadow;
  final Color accent;
  final Color chipUnselected;

  static const AppThemeColors light = AppThemeColors(
    background: AppColors.white,
    backgroundSoft: AppColors.lightBackground,
    surface: AppColors.lightSurface,
    card: AppColors.white,
    inputFill: AppColors.lightInputFill,
    textPrimary: AppColors.lightTextPrimary,
    textSecondary: AppColors.lightTextSecondary,
    border: AppColors.lightBorder,
    divider: Color(0xFFE5E7EB),
    shadow: Color(0x12000000),
    accent: AppColors.primary,
    chipUnselected: AppColors.secondary,
  );

  static const AppThemeColors dark = AppThemeColors(
    background: AppColors.darkBackground,
    backgroundSoft: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    card: AppColors.darkSurface,
    inputFill: AppColors.darkInputFill,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    border: AppColors.darkBorder,
    divider: Color(0xFF2A3248),
    shadow: Color(0x40000000),
    accent: AppColors.text,
    chipUnselected: AppColors.darkInputFill,
  );

  @override
  AppThemeColors copyWith({
    Color? background,
    Color? backgroundSoft,
    Color? surface,
    Color? card,
    Color? inputFill,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? divider,
    Color? shadow,
    Color? accent,
    Color? chipUnselected,
  }) {
    return AppThemeColors(
      background: background ?? this.background,
      backgroundSoft: backgroundSoft ?? this.backgroundSoft,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      inputFill: inputFill ?? this.inputFill,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      shadow: shadow ?? this.shadow,
      accent: accent ?? this.accent,
      chipUnselected: chipUnselected ?? this.chipUnselected,
    );
  }

  /// دالة lerp بتخلي الانتقال بين الفاتح والداكن ناعم (animated) بدل ما يقفز فجأة.
  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      background: Color.lerp(background, other.background, t)!,
      backgroundSoft: Color.lerp(backgroundSoft, other.backgroundSoft, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      chipUnselected: Color.lerp(chipUnselected, other.chipUnselected, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppThemeColors get appColors =>
      Theme.of(this).extension<AppThemeColors>() ?? AppThemeColors.light;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
