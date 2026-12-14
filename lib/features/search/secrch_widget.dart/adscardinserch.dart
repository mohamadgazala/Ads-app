import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';

class AdsCardInSearch extends StatelessWidget {
  final String? imagepath;
  final String? title;
  final double? price;
  final String? currency;

  const AdsCardInSearch({
    super.key,
    this.imagepath,
    this.title,
    this.price,
    this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imagepath ?? '',
            height: 168.w(context),
            width: 168.w(context),
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 168.w(context),
              width: 168.w(context),
              color: AppColors.secondary,
            ),
          ),
        ),
        SizedBox(height: 8.h(context)),
        Text(
          title ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.s14_w400(color: AppColors.black),
        ),
        Text(
          // (قديم) '${price ?? ''} ${currency ?? ''}',
          // (جديد) مشان ما يطلع 9750.0 بدل 9750
          '${price == price?.roundToDouble() ? price?.toInt() ?? '' : price} ${currency ?? ''}',
          style: AppTextStyle.s14_w600(color: AppColors.black),
        ),
      ],
    );
  }
}
