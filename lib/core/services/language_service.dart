import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/models/apis/language_model.dart';
import 'package:flutter/material.dart';

/// خدمة اللغة المفصولة عن GetX: تستخدم ValueNotifier لتحديث MaterialApp تلقائياً.
class LanguageService {
  LanguageService({required this.storage}) {
    _loadInitial();
  }

  final LocalStorageService storage;

  late final ValueNotifier<Locale> localeNotifier;
  late String appLanguage;

  bool get isAr => appLanguage == 'ar';

  Locale get locale => localeNotifier.value;

  String get localeKey {
    switch (appLanguage) {
      case 'ar':
        return 'ar_SA';
      case 'tr':
        return 'tr_TR';
      default:
        return 'en_US';
    }
  }

  void _loadInitial() {
    appLanguage = storage.getAppLanguage().culture ?? 'ar';
    localeNotifier = ValueNotifier<Locale>(_localeFromCode(appLanguage));
  }

  Future<void> changeLanguage(String culture) async {
    appLanguage = culture;
    await storage.saveAppLanguage(
      langModel: LanguageModel(id: '', culture: culture, isActive: true),
    );
    localeNotifier.value = _localeFromCode(culture);
    _rebuildApp();
  }

  /// translation() بتقرأ اللغة الحالية بدون ما تسجّل اعتماد على الـ Locale، فالشاشات المفتوحة ما بتعرف إنها لازم تتحدث.
  /// فمنعلّم كل العناصر إنها "لازم تنبني من جديد" لتتبدّل النصوص فوراً.
  void _rebuildApp() {
    void rebuild(Element element) {
      element.markNeedsBuild();
      element.visitChildren(rebuild);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  }

  Locale _localeFromCode(String code) {
    switch (code) {
      case 'ar':
        return const Locale('ar', 'SA');
      case 'tr':
        return const Locale('tr', 'TR');
      default:
        return const Locale('en', 'US');
    }
  }
}
