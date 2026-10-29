import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/features/home/home_widget/ProductGridCard.dart';
import 'package:Ads_app/features/home/home_widget/category_card.dart';
import 'package:Ads_app/features/home/home_widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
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
                  Row(
                    children: [
                      CircleAvatar(radius: 20.r(context)),
                      SizedBox(width: 15.w(context)),
                      Expanded(
                        child: Container(
                          height: 40.w(context),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10.r(context),
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => Get.bottomSheet(
                                  Obx(
                                    () => ListView(
                                      shrinkWrap: true,
                                      children: [
                                        for (final g
                                            in controller.governorateList)
                                          ListTile(
                                            title: Text(
                                              controller.localizedName(
                                                ar: g.nameAr,
                                                en: g.nameEn,
                                              ),
                                            ),
                                            trailing:
                                                g.id ==
                                                    controller
                                                        .selectedGovernorate
                                                        .value
                                                        ?.id
                                                ? const Icon(Icons.check)
                                                : null,
                                            onTap: () {
                                              controller.selectGovernorate(g);
                                              Get.back();
                                            },
                                          ),
                                      ],
                                    ),
                                  ),
                                  backgroundColor: AppColors.white,
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/homeimages/location-pin-svgrepo (1) 1.png',
                                      color: Colors.grey,
                                      width: 20.w(context),
                                      height: 20.h(context),
                                    ),
                                    SizedBox(width: 5.w(context)),
                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth: 70.w(context),
                                      ),
                                      child: Obx(() {
                                        final g = controller
                                            .selectedGovernorate
                                            .value;
                                        return Text(
                                          g == null
                                              ? translation(
                                                  'select_governorate',
                                                )
                                              : controller.localizedName(
                                                  ar: g.nameAr,
                                                  en: g.nameEn,
                                                ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyle.s11_w400(
                                            color: AppColors.black,
                                          ),
                                        );
                                      }),
                                    ),
                                    const Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 22.h(context),
                                width: 1.w(context),
                                color: AppColors.secondary,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  translation('search_hint'),
                                  style: AppTextStyle.s11_w400(
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 15.w(context)),
                      Container(
                        width: 40.w(context),
                        height: 40.h(context),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10.r(context),
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Obx(() {
                            final count = notificationService.cnt.value;

                            return Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Image.asset(
                                  'assets/images/homeimages/notification 1.png',
                                ),

                                if (count > 0)
                                  Positioned(
                                    top: -15,
                                    right: -15,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      constraints: const BoxConstraints(
                                        minWidth: 18,
                                        minHeight: 18,
                                      ),
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        // count > 99 ? '99+' : '$count',
                                        '$count',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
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
                  // أفضل العروض قربك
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
                  Obx(() {
                    if (controller.isNearbyLoading) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: SizedBox(
                          height: 118.w(context),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 4,
                            itemBuilder: (context, index) => Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: 27.w(context),
                              ),
                              child: Container(
                                width: 100.w(context),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return SizedBox(
                      height: 118.w(context),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.nearbyList.length,
                        itemBuilder: (context, index) {
                          final ad = controller.nearbyList[index];
                          return Padding(
                            padding: EdgeInsetsDirectional.only(
                              end: 27.w(context),
                            ),
                            child: ProductCard(
                              imageUrl: ad.thumbnailUrl,
                              price: '${ad.price ?? ''} ${ad.currency ?? ''}',
                              title: ad.title ?? '',
                            ),
                          );
                        },
                      ),
                    );
                  }),

                  //وصل حديثاً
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
                  Obx(() {
                    if (controller.isRecentLoading) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: SizedBox(
                          height: 118.w(context),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 4,
                            itemBuilder: (context, index) => Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: 27.w(context),
                              ),
                              child: Container(
                                width: 100.w(context),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return SizedBox(
                      height: 118.w(context),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.recentList.length,
                        itemBuilder: (context, index) {
                          final ad = controller.recentList[index];
                          return Padding(
                            padding: EdgeInsetsDirectional.only(
                              end: 27.w(context),
                            ),
                            child: ProductCard(
                              imageUrl: ad.thumbnailUrl,
                              price: '${ad.price ?? ''} ${ad.currency ?? ''}',
                              title: ad.title ?? '',
                            ),
                          );
                        },
                      ),
                    );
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
