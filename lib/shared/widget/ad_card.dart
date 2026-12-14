import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/shared/widget/save_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdCard extends StatelessWidget {
  final AdCardModel ad;

  const AdCard({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    final price = ad.price;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                ad.thumbnailUrl ?? '',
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
            Positioned(
              top: 10,
              right: 10,
              child: Obx(
                () => SaveButton(
                  isSaved: savedController.isSaved(ad),
                  onTap: () => savedController.toggleSave(ad),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h(context)),
        Text(
          ad.title ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.s14_w400(color: AppColors.black),
        ),
        Text(
          // مشان ما يطلع 9750.0 بدل 9750
          '${price == price?.roundToDouble() ? price?.toInt() ?? '' : price} ${ad.currency ?? ''}',
          style: AppTextStyle.s14_w600(color: AppColors.black),
        ),
      ],
    );
  }
}
