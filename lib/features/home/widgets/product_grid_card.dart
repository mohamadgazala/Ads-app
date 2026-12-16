import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:flutter/material.dart';

class ProductGridCard extends StatelessWidget {
  final String? image;
  final String label;
  final String adsCount;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const ProductGridCard({
    super.key,
    required this.label,
    required this.adsCount,
    required this.width,
    required this.height,
    this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image ?? '',
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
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
      ),
    );
  }
}
