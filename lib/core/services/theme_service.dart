import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// (قديم) كان يستخدم Get.changeThemeMode و RxBool.
/// (جديد) صار يعتمد على ValueNotifier<ThemeMode> النقي من فلاتر ليفصل الثيم عن GetX.
class ThemeService {
  ThemeService({required this.storage}) {
    final savedDark = storage.getDarkMode();
    themeModeNotifier = ValueNotifier<ThemeMode>(
      savedDark ? ThemeMode.dark : ThemeMode.light,
    );
  }

  final LocalStorageService storage;

  late final ValueNotifier<ThemeMode> themeModeNotifier;

  ThemeMode get themeMode => themeModeNotifier.value;
  bool get isDarkMode => themeMode == ThemeMode.dark;

  ThemeData get lightTheme => AppTheme.light;
  ThemeData get darkTheme => AppTheme.dark;

  Future<void> setDarkMode(bool value) async {
    themeModeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
    await storage.setDarkMode(value: value);
  }

  Future<void> toggleTheme() => setDarkMode(!isDarkMode);
}
