import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/search/secrch_widget.dart/category_widget.dart';
import 'package:Ads_app/shared/widget/ad_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  void initState() {
    super.initState();
    // كل ما نفتح الشاشة منجيب المحفوظات من جديد (بعد أول رسم)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      savedController.loadScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = savedController;
    return Scaffold(
      backgroundColor: AppColors.ofwhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Text(
                translation('saved_title'),
                style: AppTextStyle.s18_w700(color: AppColors.black),
              ),
              SizedBox(height: 15.h(context)),
              SizedBox(
                height: 50.h(context),
                child: Obx(() {
                  final categories = controller.categoryList.toList();
                  final selectedId = controller.selectedCategoryId.value;
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length + 1,
                    itemBuilder: (context, index) {
                      final category = index == 0
                          ? null
                          : categories[index - 1];
                      return GestureDetector(
                        onTap: () => controller.selectCategory(category?.id),
                        child: CategoryWidget(
                          select: selectedId == category?.id,
                          category: category == null
                              ? translation('general_all')
                              : controller.localizedName(
                                  ar: category.nameAr,
                                  en: category.nameEn,
                                ),
                        ),
                      );
                    },
                  );
                }),
              ),
              SizedBox(height: 30.h(context)),
              Obx(() {
                final ads = controller.visibleList;
                final isLoading = controller.isSavedLoading;
                final isFailed = controller.savedFailed.value;

                if (isLoading) {
                  return const CircularProgressIndicator();
                }
                if (isFailed) {
                  return TextButton(
                    onPressed: controller.getSavedList,
                    child: Text(
                      translation('retry'),
                      style: AppTextStyle.s14_w600(color: AppColors.primary),
                    ),
                  );
                }
                if (ads.isEmpty) {
                  return Text(
                    translation('no_saved_ads'),
                    style: AppTextStyle.s14_w400(color: AppColors.black),
                  );
                }
                return GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  padding: EdgeInsets.zero,
                  mainAxisSpacing: 20.w(context),
                  crossAxisSpacing: 18.w(context),
                  children: ads
                      .map<Widget>(
                        (ad) => AdCard(key: ValueKey(ad.id), ad: ad),
                      )
                      .toList(),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
