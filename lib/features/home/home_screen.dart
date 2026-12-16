import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/utils/app_formatters.dart';
import 'package:Ads_app/features/home/home_view_model.dart';
import 'package:Ads_app/features/home/widgets/category_card.dart';
import 'package:Ads_app/features/home/widgets/product_card.dart';
import 'package:Ads_app/features/home/widgets/product_grid_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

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
    final colors = context.appColors;

    return GetBuilder<HomeViewModel>(
      init: homeViewModel,
      builder: (vm) => Scaffold(
        backgroundColor: colors.backgroundSoft,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: vm.loadAll,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 8.0,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: vm.openProfileDetails,
                          child: CircleAvatar(
                            radius: 20.r(context),
                            backgroundColor: colors.chipUnselected,
                            child: Icon(
                              Icons.person_outline,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        SizedBox(width: 15.w(context)),
                        Expanded(
                          child: Container(
                            height: 40.w(context),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.shadow,
                                  blurRadius: 10.r(context),
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: vm.openGovernoratePicker,
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/homeimages/location-pin-svgrepo (1) 1.png',
                                        color: colors.textSecondary,
                                        width: 20.w(context),
                                        height: 20.h(context),
                                      ),
                                      SizedBox(width: 5.w(context)),
                                      ConstrainedBox(
                                        constraints: BoxConstraints(
                                          maxWidth: 70.w(context),
                                        ),
                                        child: Obx(() {
                                          final g =
                                              vm.selectedGovernorate.value;
                                          return Text(
                                            g == null
                                                ? translation('general_all')
                                                : vm.localizedName(
                                                    ar: g.nameAr,
                                                    en: g.nameEn,
                                                  ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTextStyle.s11_w400(
                                              color: colors.textPrimary,
                                            ),
                                          );
                                        }),
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        color: colors.textSecondary,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 22.h(context),
                                  width: 1.w(context),
                                  color: colors.divider,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () => vm.openSearch(),
                                    child: Container(
                                      height: double.infinity,
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text(
                                        translation('search_hint'),
                                        style: AppTextStyle.s11_w400(
                                          color: colors.textSecondary,
                                        ),
                                      ),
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
                            color: colors.surface,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: colors.shadow,
                                blurRadius: 10.r(context),
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Image.asset(
                              'assets/images/homeimages/notification 1.png',
                              color: context.isDark ? colors.textPrimary : null,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(() {
                      if (vm.isCategoryLoading || vm.isStatsLoading) {
                        return SizedBox(
                          height: 267.h(context),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              CategoryCard(
                                image: 'assets/images/homeimages/images 2.png',
                                label: translation('category_electronics'),
                                width: 102.w(context),
                                height: 122.h(context),
                                labelRight: 30,
                                labelBottom: 6,
                                onTap: () => vm.openSearch(
                                  categoryNameEn: 'electronics',
                                ),
                              ),
                              SizedBox(height: 20.h(context)),
                              CategoryCard(
                                image: 'assets/images/homeimages/images 3.png',
                                label: translation('category_jobs'),
                                labelRight: 36,
                                labelBottom: 5,
                                width: 102.w(context),
                                height: 132.h(context),
                                onTap: () =>
                                    vm.openSearch(categoryNameEn: 'jobs'),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              ProductGridCard(
                                image:
                                    'assets/images/homeimages/car-running-on-road-city-600nw-2647951177 1.png',
                                label: translation('category_cars'),
                                adsCount: '${vm.stats.value?.carsCount ?? 0}',
                                width: 216.w(context),
                                height: 140.h(context),
                                onTap: () =>
                                    vm.openSearch(categoryNameEn: 'cars'),
                              ),
                              SizedBox(height: 20.h(context)),
                              ProductGridCard(
                                image:
                                    'assets/images/homeimages/image prodact 2.png',
                                label: translation('category_real_estate'),
                                adsCount:
                                    '${vm.stats.value?.realEstateCount ?? 0}',
                                width: 216.w(context),
                                height: 110.h(context),
                                onTap: () => vm.openSearch(
                                  categoryNameEn: 'real estate',
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                    SizedBox(height: 25.h(context)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        translation('best_deals_near_you'),
                        style: AppTextStyle.s14_w800(color: colors.textPrimary),
                      ),
                    ),
                    SizedBox(height: 21.h(context)),
                    Obx(() {
                      if (vm.isNearbyLoading) {
                        return _HorizontalShimmer(colors: colors);
                      }
                      return SizedBox(
                        height: 118.w(context),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: vm.nearbyList.length,
                          itemBuilder: (context, index) {
                            final ad = vm.nearbyList[index];
                            return Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: 27.w(context),
                              ),
                              child: ProductCard(
                                imageUrl: ad.thumbnailUrl,
                                price: AppFormatters.price(
                                  ad.price,
                                  ad.currency,
                                ),
                                title: ad.title ?? '',
                              ),
                            );
                          },
                        ),
                      );
                    }),
                    SizedBox(height: 25.h(context)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        translation('newly_arrived'),
                        style: AppTextStyle.s14_w800(color: colors.textPrimary),
                      ),
                    ),
                    SizedBox(height: 21.h(context)),
                    Obx(() {
                      if (vm.isRecentLoading) {
                        return _HorizontalShimmer(colors: colors);
                      }
                      return SizedBox(
                        height: 118.w(context),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: vm.recentList.length,
                          itemBuilder: (context, index) {
                            final ad = vm.recentList[index];
                            return Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: 27.w(context),
                              ),
                              child: ProductCard(
                                imageUrl: ad.thumbnailUrl,
                                price: AppFormatters.price(
                                  ad.price,
                                  ad.currency,
                                ),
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
      ),
    );
  }
}

class _HorizontalShimmer extends StatelessWidget {
  const _HorizontalShimmer({required this.colors});

  final AppThemeColors colors;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: colors.chipUnselected,
      highlightColor: colors.surface,
      child: SizedBox(
        height: 118.w(context),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsetsDirectional.only(end: 27.w(context)),
            child: Container(
              width: 100.w(context),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
