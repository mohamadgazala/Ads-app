import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/home/home_controller.dart';

void showGovernoratesBottomSheet(
  BuildContext context,
  HomeController controller,
) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Obx(
          () => ListView(
            shrinkWrap: true,
            children: [
              Text(
                translation('select_governorate'),
                style: AppTextStyle.s16_w700(color: AppColors.black),
              ),
              for (final governorate in controller.governorateList)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    controller.localizedName(
                      ar: governorate.nameAr,
                      en: governorate.nameEn,
                    ),
                    style: AppTextStyle.s14_w500(color: AppColors.black),
                  ),
                  trailing:
                      governorate.id == controller.selectedGovernorate.value?.id
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () {
                    controller.selectGovernorate(governorate);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    ),
  );
}