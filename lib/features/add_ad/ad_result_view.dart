import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:Ads_app/features/add_ad/ad_preview_screen.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AdResultView extends StatelessWidget {
  const AdResultView({super.key, required this.controller});
  final AddAdController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.details.value?.status?.toLowerCase();
      var titleKey = 'ad_saved_unknown';
      var bodyKey = 'ad_saved_unknown_body';
      var icon = Icons.help_outline;
      if (status == 'active') {
        titleKey = 'ad_published';
        bodyKey = 'ad_published_body';
        icon = Icons.check_circle_outline;
      } else if (status == 'pending' ||
          status == 'pending_review' ||
          status == 'under_review') {
        titleKey = 'ad_pending';
        bodyKey = 'ad_pending_body';
        icon = Icons.schedule;
      } else if (status == 'rejected') {
        titleKey = 'ad_rejected';
        bodyKey = 'ad_rejected_body';
        icon = Icons.error_outline;
      }
      final images = controller.uploadedPhotos;
      return ListView(
        padding: EdgeInsets.symmetric(vertical: 28.h(context)),
        children: [
          Container(
            width: 130.r(context),
            height: 130.r(context),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
            ),
            child: Icon(icon, color: AppColors.primary, size: 56.r(context)),
          ),
          SizedBox(height: 40.h(context)),
          Text(
            translation(titleKey),
            textAlign: TextAlign.center,
            style: AppTextStyle.s20_w600(color: AppColors.black),
          ),
          SizedBox(height: 12.h(context)),
          Text(
            translation(bodyKey),
            maxLines: 8,
            textAlign: TextAlign.center,
            style: AppTextStyle.s14_w400(color: AppColors.primary),
          ),
          if (status != null) ...[
            SizedBox(height: 10.h(context)),
            Text(
              '${translation('ad_status')}: $status',
              textAlign: TextAlign.center,
              style: AppTextStyle.s12_w400(color: AppColors.primary),
            ),
          ],
          SizedBox(height: 28.h(context)),
          Container(
            padding: EdgeInsets.all(12.r(context)),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r(context)),
            ),
            child: Row(
              children: [
                if (images.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.r(context)),
                    child: Image.network(
                      controller.primaryPhoto?.url ?? '',
                      width: 72.w(context),
                      height: 66.h(context),
                      fit: BoxFit.cover,
                      errorBuilder:
                          (_, __, ___) => const Icon(
                            Icons.broken_image_outlined,
                            color: AppColors.primary,
                          ),
                    ),
                  ),
                SizedBox(width: 12.w(context)),
                Expanded(
                  child: Text(
                    controller.title.text,
                    maxLines: 3,
                    style: AppTextStyle.s14_w600(color: AppColors.black),
                  ),
                ),
                SizedBox(width: 8.w(context)),
                Text(
                  '${controller.price.text} ${controller.currency}',
                  style: AppTextStyle.s12_w600(color: AppColors.black),
                ),
              ],
            ),
          ),
          if (status == 'rejected') ...[
            SizedBox(height: 20.h(context)),
            Text(
              translation('ad_no_rejection_reason'),
              maxLines: 5,
              style: AppTextStyle.s14_w400(color: AppColors.primary),
            ),
          ],
          SizedBox(height: 28.h(context)),
          AdActionButton(
            text: translation('ad_view_mine'),
            onPressed:
                () => Get.to(() => AdPreviewScreen(controller: controller)),
          ),
          SizedBox(height: 16.h(context)),
          AdActionButton(
            text: translation('ad_edit'),
            onPressed: controller.editAd,
          ),
          SizedBox(height: 16.h(context)),
          AdActionButton(
            text: translation('ad_back_home'),
            secondary: true,
            onPressed: () => Get.back(),
          ),
          SizedBox(height: 16.h(context)),
          TextButton(
            onPressed: controller.refreshDetails,
            child: Text(
              translation('ad_refresh_status'),
              style: AppTextStyle.s14_w400(color: AppColors.primary),
            ),
          ),
          if (status == 'active' &&
              controller.shareSlug?.isNotEmpty == true) ...[
            TextButton(
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: controller.shareUrl),
                );
                controller.notify('ad_link_copied');
              },
              child: Text(
                translation('ad_copy_link'),
                style: AppTextStyle.s14_w400(color: AppColors.text),
              ),
            ),
            Text(
              translation('ad_share_api_notice'),
              maxLines: 4,
              textAlign: TextAlign.center,
              style: AppTextStyle.s12_w400(color: AppColors.primary),
            ),
          ],
        ],
      );
    });
  }
}
