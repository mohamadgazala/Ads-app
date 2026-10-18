import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

//الي كتابة فوق يسار
class Productgridcard extends StatelessWidget {
  //final String? imageUrl;
  final String? image;
  final String label;
  final String adsCount;
  final double width;
  final double height;

  const Productgridcard({
    super.key,
    //  required this.imageUrl,
    required this.label,
    required this.adsCount,
    required this.width,
    required this.height,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            image ?? '',
            // imageUrl ?? '',
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (_,_, _) => Container(
              width: width,
              height: height,
              color: AppColors.secondary,
            ),
          ),
        ),
        Image.asset('assets/images/homeimages/Rectangle 7.png'),
        Positioned(
          right: 10,
          top: 6,
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.white,
              fontFamily: 'Cairo',
              fontSize: 11.sp(context),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Positioned(
          right: 10,
          top: 24,
          child: Text(
            '($adsCount${translation('ads_count_suffix')})',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: 'Cairo',
              fontSize: 8.sp(context),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
