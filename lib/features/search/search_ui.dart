import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/search/secrch_widget.dart/adscardinserch.dart';
import 'package:Ads_app/features/search/secrch_widget.dart/category_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: searchController,
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SafeArea(
            child: SingleChildScrollView(
              controller: controller.scrollController,
              child: Column(
                children: [
                  SizedBox(
                    width: 354.w(context),
                    height: 45.h(context),
                    child: TextFormField(
                      controller: controller.searchfildcontroller,
                      //onChanged: (_) => controller.onSearchChanged(),
                      onChanged: (value) => controller.searchText.value = value,
                      decoration: InputDecoration(
                        hintText: translation('search_any_think_you_want'),
                        hintStyle: AppTextStyle.s12_w400(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r(context)),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Color(0xffF3F4F5),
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
                  SizedBox(height: 15.h(context)),
                  SizedBox(
                    height: 50.h(context),
                    child: Obx(() {
                      // منقرأ القيم هون مشان Obx يحس عليها (itemBuilder بيتنفذ بعدين)
                      final categories = controller.categoryList.toList();
                      final selectedId = controller.selectedCategoryId.value;
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        // أول عنصر هو "الكل"
                        itemCount: categories.length + 1,
                        itemBuilder: (BuildContext context, int index) {
                          final category = index == 0
                              ? null
                              : categories[index - 1];
                          return GestureDetector(
                            onTap: () =>
                                controller.selectCategory(category?.id),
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
                  Obx(
                    () => GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      // (قديم) padding: EdgeInsetsDirectional.only(end: 20.w(context)),
                      padding: EdgeInsets.zero,
                      mainAxisSpacing: 20.w(context),
                      // (قديم) crossAxisSpacing: 20.w(context),
                      crossAxisSpacing: 18.w(context), // متل الفيغما
                      children: controller.adsList.map<Widget>((ad) {
                        return GestureDetector(
                          onTap: () {},
                          child: AdsCardInSearch(
                            imagepath: ad.thumbnailUrl,
                            title: ad.title,
                            price: ad.price,
                            currency: ad.currency,
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // تحت الشبكة: لودر، أو إعادة المحاولة، أو ما في نتائج
                  Obx(() {
                    final isLoading = controller.adsloding;
                    final isEmpty = controller.adsList.isEmpty;
                    final isFailed = controller.adsFailed.value;

                    if (isLoading) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (isFailed) {
                      return TextButton(
                        onPressed: controller.getAds,
                        child: Text(
                          translation('retry'),
                          style: AppTextStyle.s14_w600(color: AppColors.primary),
                        ),
                      );
                    }
                    if (isEmpty) {
                      return Text(
                        translation('no_ads_yet'),
                        style: AppTextStyle.s14_w400(color: AppColors.black),
                      );
                    }
                    return const SizedBox();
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
