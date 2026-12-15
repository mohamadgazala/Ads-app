import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/features/profile/profile_controller.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.white : AppColors.black;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final cardColor = isDark ? const Color(0xFF1C2233) : AppColors.white;

    return GetBuilder<ProfileController>(
      init: profileController,
      builder: (controller) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Obx(() {
            if (controller.isProfileLoading && controller.profile.value == null) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (controller.profile.value == null &&
                controller.errorMessage.value != null) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w(context)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        controller.errorMessage.value!,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.s14_w500(color: textColor),
                      ),
                      SizedBox(height: 16.h(context)),
                      AppButton(
                        width: 180.w(context),
                        text: translation('retry'),
                        onPressed: controller.loadAll,
                      ),
                    ],
                  ),
                ),
              );
            }

            final profile = controller.profile.value;
            final user = profile?.user;
            final memberYear = controller.memberSinceYear();

            return RefreshIndicator(
              onRefresh: controller.loadAll,
              color: AppColors.primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: 18.w(context),
                  vertical: 14.h(context),
                ),
                child: Column(
                  children: [
                    // ترويسة الشاشة مع زر الإعدادات بالزاوية اليسرى (في RTL)
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: InkWell(
                        onTap: controller.goToProfileDetails,
                        borderRadius: BorderRadius.circular(24.r(context)),
                        child: Container(
                          width: 42.r(context),
                          height: 42.r(context),
                          decoration: BoxDecoration(
                            color: cardColor,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(
                                  isDark ? 0.25 : 0.06,
                                ),
                                blurRadius: 12,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.settings_outlined,
                            size: 22.r(context),
                            color: textColor,
                          ),
                        ),
                      ),
                    ),
                    // صورة المستخدم مع إطار وشارة التوثيق
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 108.r(context),
                          height: 108.r(context),
                          padding: EdgeInsets.all(4.r(context)),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary,
                              width: 2.5,
                            ),
                          ),
                          child: ClipOval(
                            child: (user?.avatarUrl?.isNotEmpty ?? false)
                                ? Image.network(
                                    user!.avatarUrl!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        _AvatarFallback(),
                                  )
                                : _AvatarFallback(),
                          ),
                        ),
                        if (user?.isVerified ?? false)
                          PositionedDirectional(
                            bottom: 2.r(context),
                            start: 4.r(context),
                            child: Container(
                              width: 26.r(context),
                              height: 26.r(context),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).scaffoldBackgroundColor,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.verified,
                                size: 15.r(context),
                                color: AppColors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 12.h(context)),
                    Text(
                      user?.fullName ?? '',
                      style: AppTextStyle.s22_w600(color: textColor),
                    ),
                    if (memberYear.isNotEmpty) ...[
                      SizedBox(height: 4.h(context)),
                      Text(
                        '${translation('member_since')}$memberYear',
                        style: AppTextStyle.s12_w400(color: subtitleColor),
                      ),
                    ],
                    SizedBox(height: 22.h(context)),
                    // بطاقة الإعلانات النشطة (البطاقة الداكنة العريضة)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20.r(context)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.r(context)),
                        gradient: const LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [Color(0xFF1F2B52), Color(0xFF070A12)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.16),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.topEnd,
                            child: Text(
                              'NORTH STAR METRIC',
                              style: AppTextStyle.s10_w500(
                                color: Colors.white60,
                              ),
                            ),
                          ),
                          SizedBox(height: 18.h(context)),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '${profile?.activeAdsCount ?? 0}',
                                style: AppTextStyle.s32_w700(
                                  color: AppColors.white,
                                ),
                              ),
                              SizedBox(width: 10.w(context)),
                              Text(
                                translation('active_ads_label'),
                                style: AppTextStyle.s14_w400(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h(context)),
                    // بطاقتا الإحصائيات: إجمالي المشاهدات والمنتجات المباعة
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            cardColor: cardColor,
                            isDark: isDark,
                            iconWidget: SvgPicture.asset(
                              'assets/images/profile/Overlay.svg',
                              width: 44.r(context),
                              height: 44.r(context),
                            ),
                            value: ProfileController.formatCompactCount(
                              profile?.totalViews ?? 0,
                            ),
                            label: translation('total_views'),
                            textColor: textColor,
                            subtitleColor: subtitleColor,
                          ),
                        ),
                        SizedBox(width: 14.w(context)),
                        Expanded(
                          child: _StatCard(
                            cardColor: cardColor,
                            isDark: isDark,
                            iconWidget: Container(
                              width: 44.r(context),
                              height: 44.r(context),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE9DFD3),
                                borderRadius: BorderRadius.circular(
                                  12.r(context),
                                ),
                              ),
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                size: 22.r(context),
                                color: const Color(0xFF9C8468),
                              ),
                            ),
                            value: '${profile?.soldCount ?? 0}',
                            label: translation('sold_products'),
                            textColor: textColor,
                            subtitleColor: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    // عنوان قسم إعلاناتي الحالية + عرض الكل
                    Row(
                      children: [
                        Text(
                          translation('my_current_ads'),
                          style: AppTextStyle.s18_w600(color: textColor),
                        ),
                        const Spacer(),
                        if (controller.myAds.length > 3)
                          InkWell(
                            onTap: controller.toggleShowAllAds,
                            child: Text(
                              controller.showAllAds.value
                                  ? translation('show_less')
                                  : translation('view_all'),
                              style: AppTextStyle.s13_w600(
                                color: isDark
                                    ? AppColors.text
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 14.h(context)),
                    if (controller.isMyAdsLoading && controller.myAds.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.h(context)),
                        child: const CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      )
                    else if (controller.myAds.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.h(context)),
                        child: Text(
                          translation('no_ads_yet'),
                          style: AppTextStyle.s14_w400(color: subtitleColor),
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.displayedAds.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: 12.h(context)),
                        itemBuilder: (context, index) => _MyAdItemCard(
                          ad: controller.displayedAds[index],
                          timeAgo: controller.formatTimeAgo(
                            controller.displayedAds[index].createdAt,
                          ),
                          cardColor: cardColor,
                          textColor: textColor,
                          subtitleColor: subtitleColor,
                          isDark: isDark,
                        ),
                      ),
                    SizedBox(height: 16.h(context)),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.cardColor,
    required this.isDark,
    required this.iconWidget,
    required this.value,
    required this.label,
    required this.textColor,
    required this.subtitleColor,
  });

  final Color cardColor;
  final bool isDark;
  final Widget iconWidget;
  final String value;
  final String label;
  final Color textColor;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r(context)),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          iconWidget,
          SizedBox(height: 12.h(context)),
          Text(value, style: AppTextStyle.s20_w600(color: textColor)),
          SizedBox(height: 4.h(context)),
          Text(label, style: AppTextStyle.s12_w400(color: subtitleColor)),
        ],
      ),
    );
  }
}

class _MyAdItemCard extends StatelessWidget {
  const _MyAdItemCard({
    required this.ad,
    required this.timeAgo,
    required this.cardColor,
    required this.textColor,
    required this.subtitleColor,
    required this.isDark,
  });

  final AdCardModel ad;
  final String timeAgo;
  final Color cardColor;
  final Color textColor;
  final Color subtitleColor;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final statusStyle = _resolveStatusBadge(ad.status);

    return Container(
      padding: EdgeInsets.all(12.r(context)),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r(context)),
            child: (ad.thumbnailUrl?.isNotEmpty ?? false)
                ? Image.network(
                    ad.thumbnailUrl!,
                    width: 72.r(context),
                    height: 72.r(context),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _AdImagePlaceholder(),
                  )
                : _AdImagePlaceholder(),
          ),
          SizedBox(width: 12.w(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        ad.title ?? '',
                        maxLines: 2,
                        style: AppTextStyle.s14_w600(color: textColor),
                      ),
                    ),
                    SizedBox(width: 8.w(context)),
                    Text(
                      ProfileController.formatPrice(ad.price, ad.currency),
                      style: AppTextStyle.s14_w800(color: textColor),
                    ),
                  ],
                ),
                SizedBox(height: 10.h(context)),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w(context),
                        vertical: 3.h(context),
                      ),
                      decoration: BoxDecoration(
                        color: statusStyle.bgColor,
                        borderRadius: BorderRadius.circular(20.r(context)),
                      ),
                      child: Text(
                        statusStyle.label,
                        style: AppTextStyle.s10_w600(
                          color: statusStyle.textColor,
                        ),
                      ),
                    ),
                    if (timeAgo.isNotEmpty) ...[
                      SizedBox(width: 10.w(context)),
                      Icon(
                        Icons.access_time,
                        size: 13.r(context),
                        color: subtitleColor,
                      ),
                      SizedBox(width: 4.w(context)),
                      Text(
                        timeAgo,
                        style: AppTextStyle.s11_w400(color: subtitleColor),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _StatusBadgeStyle _resolveStatusBadge(String? status) {
    final normalized = (status ?? '').toLowerCase();
    if (normalized == 'active' || normalized == 'approved') {
      return _StatusBadgeStyle(
        label: translation('ad_status_active'),
        bgColor: const Color(0xFFE6F0FF),
        textColor: const Color(0xFF2B6CB0),
      );
    }
    if (normalized == 'sold') {
      return _StatusBadgeStyle(
        label: translation('ad_status_sold'),
        bgColor: const Color(0xFFE6F9ED),
        textColor: const Color(0xFF1F7A3E),
      );
    }
    if (normalized == 'rejected') {
      return _StatusBadgeStyle(
        label: translation('ad_status_rejected'),
        bgColor: const Color(0xFFFDE8E8),
        textColor: AppColors.red,
      );
    }
    return _StatusBadgeStyle(
      label: translation('ad_status_pending'),
      bgColor: const Color(0xFFFFF4DC),
      textColor: const Color(0xFFD9822B),
    );
  }
}

class _StatusBadgeStyle {
  const _StatusBadgeStyle({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  final String label;
  final Color bgColor;
  final Color textColor;
}

class _AvatarFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary.withOpacity(0.12),
      child: Icon(Icons.person, size: 48.r(context), color: AppColors.primary),
    );
  }
}

class _AdImagePlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.r(context),
      height: 72.r(context),
      color: AppColors.secondary.withOpacity(0.4),
      child: Icon(Icons.image_outlined, color: Colors.grey, size: 28.r(context)),
    );
  }
}

// (قديم)
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// ... كان فيها زر تسجيل خروج مؤقت فقط
