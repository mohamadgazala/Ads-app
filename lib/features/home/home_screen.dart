import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/features/home/home_widget/ProductGridCard.dart';
import 'package:Ads_app/features/home/home_widget/adslist.dart';
import 'package:Ads_app/features/home/home_widget/category_card.dart';
import 'package:Ads_app/features/home/home_widget/governorates_bottom_sheet.dart';
import 'package:Ads_app/features/home/home_widget/homeheader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return GetBuilder(
      init: homeController,
      builder: (controller) => Scaffold(
        backgroundColor: AppColors.ofwhite,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 8.0,
              ),
              child: Column(
                children: [
                  Obx(() {
                    final governorate = controller.selectedGovernorate.value;
                    return HomeHeader(
                      governorateName: governorate == null
                          ? translation('select_governorate')
                          : controller.localizedName(
                              ar: governorate.nameAr,
                              en: governorate.nameEn,
                            ),
                      onGovernorateTap: () =>
                          showGovernoratesBottomSheet(context, controller),
                      onSearchTap: () {},
                      onNotificationTap: () {},
                    );
                  }),

                  SizedBox(height: 30.h(context)),

                  Obx(() {
                    if (controller.isCategoryLoading ||
                        controller.isStatsLoading) {
                      return SizedBox(
                        height: 267.h(context),
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    }
                    // final cars = controller.categoryByName('cars');
                    // final electronics = controller.categoryByName(
                    //   'electronics',
                    // );
                    // final jobs = controller.categoryByName('jobs');
                    // final realEstate = controller.categoryByName('real estate');
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            CategoryCard(
                              image: 'assets/images/homeimages/images 2.png',
                              //imageUrl: electronics?.imageUrl,
                              label: translation('category_electronics'),
                              width: 102.w(context),
                              height: 122.h(context),
                              labelRight: 30,
                              labelBottom: 6,
                            ),
                            SizedBox(height: 20.h(context)),
                            CategoryCard(
                              image: 'assets/images/homeimages/images 3.png',
                              //imageUrl: jobs?.imageUrl,
                              label: translation('category_jobs'),
                              labelRight: 36,
                              labelBottom: 5,
                              width: 102.w(context),
                              height: 132.h(context),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Productgridcard(
                              image:
                                  'assets/images/homeimages/car-running-on-road-city-600nw-2647951177 1.png',
                              //imageUrl: cars?.imageUrl,
                              label: translation('category_cars'),
                              adsCount:
                                  '${controller.stats.value?.carsCount ?? 0}',
                              width: 216.w(context),
                              height: 140.h(context),
                            ),
                            SizedBox(height: 20.h(context)),
                            Productgridcard(
                              image:
                                  'assets/images/homeimages/image prodact 2.png',
                              //imageUrl: realEstate?.imageUrl,
                              label: translation('category_real_estate'),
                              adsCount:
                                  '${controller.stats.value?.realEstateCount ?? 0}',
                              width: 216.w(context),
                              height: 110.h(context),
                            ),
                          ],
                        ),
                      ],
                    );
                  }),

                  SizedBox(height: 25.h(context)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.centerRight,
                    child: Text(
                      translation('best_deals_near_you'),
                      style: AppTextStyle.s14_w800(color: AppColors.black),
                    ),
                  ),
                  SizedBox(height: 21.h(context)),
                  Obx(
                    () => Adslist(
                      context,
                      isLoading: controller.isNearbyLoading,
                      ads: controller.nearbyList,
                    ),
                  ),

                  SizedBox(height: 25.h(context)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.centerRight,
                    child: Text(
                      translation('newly_arrived'),
                      style: AppTextStyle.s14_w800(color: AppColors.black),
                    ),
                  ),
                  SizedBox(height: 21.h(context)),
                  Obx(
                    () => Adslist(
                      context,
                      isLoading: controller.isRecentLoading,
                      ads: controller.recentList,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
