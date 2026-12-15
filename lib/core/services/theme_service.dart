import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeService {
  ThemeService({required this.storage}) {
    isDarkMode.value = storage.getDarkMode();
  }

  final LocalStorageService storage;

  // حالة الوضع الداكن المراقبة لتحديث الواجهات مباشرة
  final RxBool isDarkMode = false.obs;

  ThemeMode get themeMode =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Cairo',
    scaffoldBackgroundColor: AppColors.white,
    cardColor: AppColors.white,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.white,
      error: AppColors.red,
    ),
  );

  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'Cairo',
    scaffoldBackgroundColor: const Color(0xFF121622),
    cardColor: const Color(0xFF1C2233),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: Color(0xFF1C2233),
      error: AppColors.red,
    ),
  );

  Future<void> setDarkMode(bool value) async {
    isDarkMode.value = value;
    await storage.setDarkMode(value: value);
    Get.changeThemeMode(themeMode);
  }

  Future<void> toggleTheme() async {
    await setDarkMode(!isDarkMode.value);
  }
}
