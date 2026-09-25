import 'package:Ads_app/core/translation/Languages/ar_language.dart';
import 'package:Ads_app/core/translation/Languages/en_language.dart';
import 'package:Ads_app/core/translation/Languages/tr_language.dart';
import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': ENLanguage.map,
    'ar_SA': ARLanguage.map,
    'tr_TR': TRLanguage.map,
  };
}

String translation(String key) => key.tr;
