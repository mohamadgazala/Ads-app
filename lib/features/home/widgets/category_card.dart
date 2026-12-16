import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String label;
  final double labelRight;
  final double labelBottom;
  final double width;
  final double height;
  final String image;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.label,
    required this.width,
    required this.height,
    this.labelRight = 30,
    this.labelBottom = 5,
    required this.image,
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
              image,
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
          Positioned(
            bottom: 0,
            left: 1,
            right: 1,
            child: Image.asset('assets/images/homeimages/Rectangle 8.png'),
          ),
          Positioned(
            bottom: labelBottom,
            right: labelRight,
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.white,
                fontFamily: 'Cairo',
                fontSize: 11.sp(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
