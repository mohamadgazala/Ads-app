import 'package:Ads_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/di/startup_bindings.dart';
import 'package:Ads_app/core/services/camera_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
//import 'package:Ads_app/features/auth/login/login_screen.dart';
import 'package:Ads_app/features/splash/splash_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

//late SharedPreferences globalPref;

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
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // تسجيل كل الـ dependencies مرة وحدة قبل runApp.
  StartupBindings().dependencies();

  runApp(const MyApp());
}
// Future<void> main() async {
//   ErrorWidget.builder = (FlutterErrorDetails details) {
//     return CustomErrorScreen(errorDetails: details);
//   };
//   WidgetsFlutterBinding.ensureInitialized();
//   await CameraService.instance.loadAvailableCameras();

//   WidgetsFlutterBinding.ensureInitialized();
//   Get.putAsync(() => SharedPreferences.getInstance());
//   //globalPref = await SharedPreferences.getInstance();
//   runApp(const MyApp());
//   languageService = LanguageService();
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // (قديم) initialBinding: StartupBindings(),
      // ليش علقته: صرنا نسجل الـ dependencies من main() قبل runApp،
      // ولو خليته رح تتنفذ مرة ثانية وبيصير تسجيل مكرر.
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      theme: ThemeData(fontFamily: 'Cairo'),
      translations: AppTranslations(),
      locale: languageService.getLocale(),
      supportedLocales: const [Locale('en', 'US'), Locale('ar', 'SA')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      textDirection: languageService.getLocale() == const Locale('ar', 'SA')
          ? TextDirection.rtl
          : TextDirection.ltr,
    );
  }
}
