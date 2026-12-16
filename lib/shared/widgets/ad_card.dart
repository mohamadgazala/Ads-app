import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/utils/app_formatters.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/shared/widgets/save_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdCard extends StatelessWidget {
  final AdCardModel ad;
  final VoidCallback? onTap;

  const AdCard({super.key, required this.ad, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Column(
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
                    color: colors.chipUnselected,
                    child: Icon(
                      Icons.image_outlined,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Obx(
                  () => SaveButton(
                    isSaved: savedViewModel.isSaved(ad),
                    onTap: () => savedViewModel.toggleSave(ad),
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
            style: AppTextStyle.s14_w400(color: colors.textPrimary),
          ),
          Text(
            AppFormatters.price(ad.price, ad.currency),
            style: AppTextStyle.s14_w600(color: colors.textPrimary),
          ),
        ],
      ),
    );
  }
}
