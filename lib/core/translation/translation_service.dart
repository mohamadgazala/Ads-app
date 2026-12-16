import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/translation/languages/ar_language.dart';
import 'package:Ads_app/core/translation/languages/en_language.dart';
import 'package:Ads_app/core/translation/languages/tr_language.dart';

/// (قديم) كانت تعتمد على GetX Translations و `key.tr`.
/// (جديد) فصلناها عن GetX بالكامل؛ بتقرأ اللغة الحالية من LanguageService مباشرة.
class AppTranslations {
  AppTranslations._();

  static Map<String, Map<String, String>> keys = {
    'en_US': ENLanguage.map,
    'ar_SA': ARLanguage.map,
    'tr_TR': TRLanguage.map,
  };

  static String translate(String key) {
    final localeKey = languageService.localeKey;
    return keys[localeKey]?[key] ?? keys['en_US']?[key] ?? key;
  }
}

String translation(String key) => AppTranslations.translate(key);
