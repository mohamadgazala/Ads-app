import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2)).then((_) {
      if (!mounted) return;
      // (قديم) Get.off(localStorageService.getLoggedIn() ? MainScreen() : LoginScreen());
      // (جديد) عبر NavigationService (go_router) بيستبدل الستاك بالكامل
      if (localStorageService.getLoggedIn()) {
        navigationService.goToMain();
      } else {
        navigationService.goToLogin();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: Image.asset(
              'assets/images/logo.png',
              height: 80.h(context),
              width: 80.w(context),
            ),),
    );
  }
}
