import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';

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
            'المحفوطات',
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
