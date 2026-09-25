import 'package:flutter/material.dart';
import 'package:Ads_app/core/constants/storage_keys.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:Ads_app/view/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late LocalStorageService _localStorageService;
  @override
  void initState() {
    super.initState();
    _localStorageService = localStorageService;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              alignment: Alignment.topCenter,
              child: Text(
                translation('profile_title'),
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 20.sp(context),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            SizedBox(height: 100.h(context)),
            AppButton(
              text: translation('logout_button'),
              onPressed: () {
                _localStorageService.remove(key: StorageKeys.loggedIn);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
