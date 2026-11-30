import 'dart:io';
import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_location_picker.dart';
import 'package:Ads_app/shared/widget/app_Text_Field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AdPhotosStep extends StatelessWidget {
  const AdPhotosStep({super.key, required this.controller});
  final AddAdController controller;

  Future<void> _pick(BuildContext context) async {
    final source = await Get.bottomSheet<ImageSource>(
      SafeArea(
        child: Container(
          color: AppColors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.primary,
                ),
                title: Text(
                  translation('ad_camera'),
                  style: AppTextStyle.s14_w400(color: AppColors.black),
                ),
                onTap: () => Get.back(result: ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library_outlined,
                  color: AppColors.primary,
                ),
                title: Text(
                  translation('ad_gallery'),
                  style: AppTextStyle.s14_w400(color: AppColors.black),
                ),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
    if (source != null) await controller.pickPhotos(source);
  }

  Widget _photo(
    BuildContext context,
    Widget image,
    VoidCallback remove, {
    bool primary = false,
    VoidCallback? makePrimary,
  }) {
    return SizedBox(
      width: 100.w(context),
      height: 112.h(context),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r(context)),
              child: image,
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: IconButton(
              tooltip: translation('ad_remove_photo'),
              onPressed: remove,
              icon: const Icon(Icons.cancel, color: AppColors.primary),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: IconButton(
              tooltip: translation('ad_primary_photo'),
              onPressed: makePrimary,
              icon: Icon(
                primary ? Icons.star : Icons.star_border,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(BuildContext context, String key) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h(context)),
      child: Text(
        translation(key),
        style: AppTextStyle.s14_w600(color: AppColors.black),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.contactFormKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() {
              final count = controller.photoCount;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InkWell(
                    onTap:
                        controller.isPicking.value || count >= 4
                            ? null
                            : () => _pick(context),
                    child: Container(
                      padding: EdgeInsets.all(24.r(context)),
                      decoration: BoxDecoration(
                        color: AppColors.ofwhite,
                        borderRadius: BorderRadius.circular(12.r(context)),
                        border: Border.all(color: AppColors.secondary),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.add_a_photo_outlined,
                            color: AppColors.primary,
                          ),
                          SizedBox(height: 10.h(context)),
                          Text(
                            translation('ad_add_photos'),
                            style: AppTextStyle.s12_w600(
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            translation('ad_photo_limit'),
                            style: AppTextStyle.s12_w400(
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h(context)),
                  Wrap(
                    spacing: 12.w(context),
                    runSpacing: 12.h(context),
                    children: [
                      ...controller.uploadedPhotos.map(
                        (image) => _photo(
                          context,
                          Image.network(
                            image.url ?? '',
                            fit: BoxFit.cover,
                            errorBuilder:
                                (_, __, ___) => const Icon(
                                  Icons.broken_image_outlined,
                                  color: AppColors.primary,
                                ),
                          ),
                          () async {
                            if (await confirmAdAction(
                              context,
                              'ad_delete_photo_confirm',
                            )) {
                              await controller.removeUploadedPhoto(image);
                            }
                          },
                          primary: image.isPrimary == true,
                        ),
                      ),
                      ...List.generate(
                        controller.photos.length,
                        (index) => _photo(
                          context,
                          Image.file(
                            File(controller.photos[index].path),
                            fit: BoxFit.cover,
                          ),
                          () => controller.removeLocalPhoto(index),
                          primary: controller.primaryIndex.value == index,
                          makePrimary:
                              () => controller.primaryIndex.value = index,
                        ),
                      ),
                    ],
                  ),
                  if (controller.imagesNeedReview.value) ...[
                    _heading(context, 'ad_review_images'),
                    AdActionButton(
                      text: translation('ad_keep_server_photos'),
                      enabled: controller.uploadedPhotos.isNotEmpty,
                      onPressed: () {
                        controller.photos.clear();
                        controller.primaryIndex.value = 0;
                        controller.imagesNeedReview.value = false;
                      },
                    ),
                    SizedBox(height: 8.h(context)),
                    AdActionButton(
                      text: translation('ad_retry_selected_photos'),
                      onPressed: () async {
                        if (await confirmAdAction(
                          context,
                          'ad_retry_photos_confirm',
                        )) {
                          controller.imagesNeedReview.value = false;
                        }
                      },
                    ),
                  ],
                ],
              );
            }),
            _heading(context, 'ad_seller_info'),
            AppTextField(
              hintText: translation('full_name_hint'),
              controller: controller.contactName,
              validator: controller.requiredText,
            ),
            SizedBox(height: 24.h(context)),
            AppTextField(
              hintText: translation('ad_phone'),
              controller: controller.contactPhone,
              keyboardType: TextInputType.phone,
              validator: controller.requiredText,
            ),
            _heading(context, 'ad_location_heading'),
            AppTextField(
              hintText: translation('ad_location_text'),
              controller: controller.locationText,
            ),
            SizedBox(height: 24.h(context)),
            AppTextField(
              hintText: translation('ad_street'),
              controller: controller.streetBuilding,
            ),
            _heading(context, 'ad_map_heading'),
            Text(
              translation('ad_map_help'),
              maxLines: 4,
              style: AppTextStyle.s12_w400(color: AppColors.black),
            ),
            SizedBox(height: 12.h(context)),
            Obx(
              () => Column(
                children: [
                  if (controller.isLocating.value)
                    const CircularProgressIndicator(),
                  AdActionButton(
                    text: translation('ad_current_location'),
                    enabled: !controller.isLocating.value,
                    onPressed: controller.locate,
                  ),
                  SizedBox(height: 12.h(context)),
                  AdLocationPicker(
                    selected: controller.location.value,
                    onSelected: (point) => controller.location.value = point,
                  ),
                  if (controller.location.value != null)
                    TextButton(
                      onPressed: () => controller.location.value = null,
                      child: Text(
                        translation('ad_clear_location'),
                        style: AppTextStyle.s12_w400(color: AppColors.primary),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 16.h(context)),
          ],
        ),
      ),
    );
  }
}
