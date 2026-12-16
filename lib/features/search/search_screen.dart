import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/search/search_view_model.dart';
import 'package:Ads_app/features/search/widgets/category_chip.dart';
import 'package:Ads_app/shared/widgets/ad_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key, this.initialCategoryId});

  final String? initialCategoryId;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<SearchViewModel>(
      init: searchViewModel,
      // مرة وحدة عند فتح الشاشة (لو حطيناها بـ build بتنعاد كل ما يفتح الكيبورد وبتصفّر التصنيف)
      initState: (state) => state.controller?.applyInitialCategory(initialCategoryId),
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SafeArea(
            child: SingleChildScrollView(
              controller: vm.scrollController,
              child: Column(
                children: [
                  Row(
                    children: [
                      if (navigationService.canPop())
                        IconButton(
                          onPressed: navigationService.pop,
                          icon: Icon(
                            Icons.arrow_back_ios,
                            size: 20.r(context),
                            color: colors.textPrimary,
                          ),
                        ),
                      Expanded(
                        child: SizedBox(
                          height: 45.h(context),
                          child: TextFormField(
                            controller: vm.searchFieldController,
                            onChanged: (value) => vm.searchText.value = value,
                            style: AppTextStyle.s14_w400(
                              color: colors.textPrimary,
                            ),
                            decoration: InputDecoration(
                              hintText: translation(
                                'search_any_think_you_want',
                              ),
                              hintStyle: AppTextStyle.s12_w400(
                                color: colors.textSecondary,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  12.r(context),
                                ),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  12.r(context),
                                ),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: colors.inputFill,
                              prefixIcon: Padding(
                                padding: EdgeInsets.all(8.0.r(context)),
                                child: Image.asset(
                                  'assets/images/Page-1.png',
                                  width: 23.r(context),
                                  height: 23.r(context),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
                  Obx(
                    () => GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      padding: EdgeInsets.zero,
                      mainAxisSpacing: 20.w(context),
                      crossAxisSpacing: 18.w(context),
                      children: vm.adsList
                          .map<Widget>(
                            (ad) => AdCard(key: ValueKey(ad.id), ad: ad),
                          )
                          .toList(),
                    ),
                  ),
                  Obx(() {
                    if (vm.isAdsLoading) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (vm.adsFailed.value) {
                      return TextButton(
                        onPressed: vm.getAds,
                        child: Text(
                          translation('retry'),
                          style: AppTextStyle.s14_w600(color: colors.accent),
                        ),
                      );
                    }
                    if (vm.adsList.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          translation('no_ads_yet'),
                          style: AppTextStyle.s14_w400(
                            color: colors.textSecondary,
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
