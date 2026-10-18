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
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return CustomErrorScreen(errorDetails: details);
  };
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

class CustomErrorScreen extends StatelessWidget {
  final FlutterErrorDetails errorDetails;

  const CustomErrorScreen({super.key, required this.errorDetails});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24.0),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFE8F5E9), Color(0xFFFFFDE7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.sentiment_satisfied_alt_rounded,
                size: 80,
                color: Color(0xFF7CB342),
              ),
              const SizedBox(height: 24),
              Text(
                translation('error_joke_message'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF33691E),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 40),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                          JokeDetailsScreen(errorDetails: errorDetails),
                    ),
                  );
                },
                child: Text(
                  translation('see_joke_button'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JokeDetailsScreen extends StatelessWidget {
  final FlutterErrorDetails errorDetails;

  const JokeDetailsScreen({super.key, required this.errorDetails});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(translation('joke_details_title')),
        backgroundColor: const Color(0xFF90A4AE),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFCFD8DC)),
          ),
          child: SingleChildScrollView(
            child: Text(
              errorDetails.exceptionAsString(),
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 14,
                color: Color(0xFF37474F),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
