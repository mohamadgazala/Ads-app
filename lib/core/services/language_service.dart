import 'dart:ui';
import 'package:Ads_app/core/di/service_locator.dart';

class LanguageService {
  String appLanguage = localStorageService.getAppLanguage()?.culture ?? "en";

  bool isAr = localStorageService.getAppLanguage()?.culture == 'ar';

  void refreshAppLanguage() {
    appLanguage = localStorageService.getAppLanguage()?.culture ?? "en";
    isAr = localStorageService.getAppLanguage()?.culture == 'ar';
  }

  Locale getLocale() {
    // refreshAppLanguage();
    if (appLanguage == 'ar') {
      return Locale('ar', 'SA');
    } else if (appLanguage == 'en') {
      return Locale('en', 'US');
    } else {
      return Locale('tr', 'TR');
    }
  }

  // Future<void> setLanguageApi({required LanguageModel languageModel}) async {
  //   await ProfileRepository().changeLanguage().then((value) {
  //     value.fold(
  //       (l) {
  //         CustomToasts.showMessage(
  //           message: '$l',
  //           messageType: MessageType.errorMessage,
  //         );
  //       },
  //       (r) {
  //         storage.saveAppLanguage(langModel: languageModel);
  //         refreshAppLanguage();
  //       },
  //     );
  //   });
  // }
}
