import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.topCenter,
          child: Text(
            translation('saved_title'),
            style: AppTextStyle.s20_w800(color: AppColors.black),
          ),
        ),
      ),
    );
  }
}
