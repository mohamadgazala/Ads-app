import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

//الي الكتابة من تحت
class CategoryCard extends StatelessWidget {
  final String imagePath;
  final String label;
  final double labelRight;
  final double labelBottom;

  const CategoryCard({
    super.key,
    required this.imagePath,
    required this.label,
    this.labelRight = 30,
    this.labelBottom = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(imagePath),
        Positioned(
          bottom: 0,
          child: Image.asset('assets/images/homeimages/Rectangle 8.png'),
        ),
        Positioned(
          bottom: labelBottom,
          right: labelRight,
          child: Text(
            label,
            style: AppTextStyle.s11_w600(color: AppColors.white),
          ),
        ),
      ],
    );
  }
}
