import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/search/widgets/category_chip.dart';
import 'package:Ads_app/shared/widgets/ad_card.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      savedViewModel.loadScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = savedViewModel;
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.backgroundSoft,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: vm.getSavedList,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Text(
                  translation('saved_title'),
                  style: AppTextStyle.s18_w700(color: colors.textPrimary),
                ),
                SizedBox(height: 15.h(context)),
                SizedBox(
                  height: 50.h(context),
                  child: Obx(() {
                    final categories = vm.categoryList.toList();
                    final selectedId = vm.selectedCategoryId.value;
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length + 1,
                      itemBuilder: (context, index) {
                        final category =
                            index == 0 ? null : categories[index - 1];
                        return CategoryChip(
                          isSelected: selectedId == category?.id,
                          label: category == null
                              ? translation('general_all')
                              : vm.localizedName(
                                  ar: category.nameAr,
                                  en: category.nameEn,
                                ),
                          onTap: () => vm.selectCategory(category?.id),
                        );
                      },
                    );
                  }),
                ),
                SizedBox(height: 24.h(context)),
                Obx(() {
                  final ads = vm.visibleList;
                  if (vm.isSavedLoading) {
                    return const Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (vm.savedFailed.value) {
                    return TextButton(
                      onPressed: vm.getSavedList,
                      child: Text(
                        translation('retry'),
                        style: AppTextStyle.s14_w600(color: colors.accent),
                      ),
                    );
                  }
                  if (ads.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        translation('no_saved_ads'),
                        style: AppTextStyle.s14_w400(
                          color: colors.textSecondary,
                        ),
                      ),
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
      ),
    );
  }
}
