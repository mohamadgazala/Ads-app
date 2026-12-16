import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/di/startup_bindings.dart';
import 'package:Ads_app/core/routing/app_router.dart';
import 'package:Ads_app/core/services/camera_service.dart';
import 'package:Ads_app/core/services/feedback_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CameraService.instance.loadAvailableCameras();
  await GoogleSignIn.instance.initialize(
    serverClientId:
        '654638949558-lm4p956t04pu1l6pb3lg195hb1pf6om9.apps.googleusercontent.com',
  );

  final prefs = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(prefs, permanent: true);
  Get.put<LocalStorageService>(
    LocalStorageService(sharedPreferences: prefs),
    permanent: true,
  );

  // تسجيل كل الـ dependencies مرة وحدة قبل runApp
  StartupBindings.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // (قديم) كان GetMaterialApp بيدير التنقل والترجمة والثيم والـ snackbars.
    // (جديد) MaterialApp.router مع go_router + ValueNotifier للثيم واللغة،
    // هيك لو شلنا GetX لاحقاً ما بيتأثر التنقل ولا الثيم ولا الترجمة ولا التنبيهات.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeService.themeModeNotifier,
      builder: (_, themeMode, __) {
        return ValueListenableBuilder<Locale>(
          valueListenable: languageService.localeNotifier,
          builder: (_, locale, __) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouter.router,
              scaffoldMessengerKey: FeedbackService.scaffoldMessengerKey,
              builder: BotToastInit(),
              theme: themeService.lightTheme,
              darkTheme: themeService.darkTheme,
              themeMode: themeMode,
              locale: locale,
              supportedLocales: const [
                Locale('en', 'US'),
                Locale('ar', 'SA'),
                Locale('tr', 'TR'),
              ],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
            );
          },
        );
      },
    );
  }
}
