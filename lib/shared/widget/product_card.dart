import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

class ProductCard extends StatelessWidget {
  final String imagePath;
  final String price;
  final String title;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.price,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: AppColors.white,
      ),
      width: 100.w(context),
    height: 118.w(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(imagePath),
          Text(
            '$price\$',
            style: AppTextStyle.s12_w700(color: AppColors.black),
          ),
          Text(
            title,
            style: AppTextStyle.s10_w800(color: AppColors.black),
          ),
        ],
      ),
    );
  }
}
