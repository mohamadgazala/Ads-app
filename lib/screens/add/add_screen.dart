import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.topCenter,
          child: Text(
            translation('add_ad_title'),
            style: AppTextStyle.s20_w800(color: AppColors.black),
          ),
        ),
      ),
    );
  }
}
