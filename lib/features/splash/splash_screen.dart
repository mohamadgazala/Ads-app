import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/features/main/main_screen.dart';
import 'package:Ads_app/features/auth/login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late LocalStorageService _localStorageService;

  @override
  void initState() {
    super.initState();
    _localStorageService = localStorageService;
    Future.delayed(Duration(seconds: 2)).then((value) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              _localStorageService.getLoggedIn() ? MainScreen() : LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.center,
            child: Image.asset(
              'assets/images/logo.png',
              height: 80.h(context),
              width: 80.w(context),
            ),
          ),
        ],
      ),
    );
  }
}
