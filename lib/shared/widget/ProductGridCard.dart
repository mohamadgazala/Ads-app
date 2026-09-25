import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

//الي كتابة فوق يسار
class Productgridcard extends StatelessWidget {
  final String imagePath;
  final String label;
  final String adsCount;

  const Productgridcard({
    super.key,
    required this.imagePath,
    required this.label,
    required this.adsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(imagePath),
        Image.asset('assets/images/homeimages/Rectangle 7.png'),
        Positioned(
          right: 7,
          top: 7,
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.white,
              fontFamily: 'Cairo',
              fontSize: 12.sp(context),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Positioned(
          right: 10.w(context),
          top: 28,
          child: Text(
            '$adsCount${translation('ads_count_suffix')}',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: 'Cairo',
              fontSize: 7.sp(context),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
