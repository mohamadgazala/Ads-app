import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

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
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 20.sp(context),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
