import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdPreviewScreen extends StatelessWidget {
  const AdPreviewScreen({super.key, required this.controller});
  final AddAdController controller;

  Widget _line(BuildContext context, String title, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: AppTextStyle.s12_w600(color: AppColors.primary)),
          Text(
            value,
            maxLines: 30,
            style: AppTextStyle.s14_w400(color: AppColors.black),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          translation('ad_my_details'),
          style: AppTextStyle.s16_w600(color: AppColors.black),
        ),
      ),
      body: Obx(() {
        final data = controller.details.value;
        return RefreshIndicator(
          onRefresh: controller.refreshDetails,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(18.r(context)),
            children: [
              if (data == null)
                _line(
                  context,
                  translation('general_information'),
                  translation('ad_preview_local'),
                ),
              if (controller.uploadedPhotos.isNotEmpty)
                SizedBox(
                  height: 230.h(context),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.uploadedPhotos.length,
                    separatorBuilder: (_, __) => SizedBox(width: 12.w(context)),
                    itemBuilder:
                        (context, index) => ClipRRect(
                          borderRadius: BorderRadius.circular(12.r(context)),
                          child: Image.network(
                            controller.uploadedPhotos[index].url ?? '',
                            width: 300.w(context),
                            fit: BoxFit.cover,
                            errorBuilder:
                                (_, __, ___) => const Icon(
                                  Icons.broken_image_outlined,
                                  color: AppColors.primary,
                                ),
                          ),
                        ),
                  ),
                ),
              _line(
                context,
                translation('ad_title'),
                data?.title ?? controller.title.text,
              ),
              _line(
                context,
                translation('ad_price'),
                '${data?.price ?? controller.price.text} ${data?.currency ?? controller.currency}',
              ),
              _line(context, translation('ad_status'), data?.status),
              _line(context, translation('ad_reference'), controller.createdId),
              _line(
                context,
                translation('ad_choose_governorate'),
                data?.governorateName,
              ),
              _line(
                context,
                translation('ad_choose_category'),
                data?.categoryName,
              ),
              _line(
                context,
                translation('ad_description'),
                data?.description ?? controller.description.text,
              ),
              ...?data?.specs?.map(
                (spec) => _line(
                  context,
                  controller.specLabel(spec.key, spec.labelAr),
                  controller.specValue(spec.value ?? ''),
                ),
              ),
              _line(
                context,
                translation('ad_seller_info'),
                data?.contactName ?? controller.contactName.text,
              ),
              _line(
                context,
                translation('ad_phone'),
                data?.contactPhone ?? controller.contactPhone.text,
              ),
              _line(
                context,
                translation('ad_location_text'),
                data?.locationText ?? controller.locationText.text,
              ),
              _line(
                context,
                translation('ad_street'),
                data?.streetBuilding ?? controller.streetBuilding.text,
              ),
            ],
          ),
        );
      }),
    );
  }
}
