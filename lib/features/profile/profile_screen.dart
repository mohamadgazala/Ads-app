import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/utils/app_formatters.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/features/profile/profile_view_model.dart';
import 'package:Ads_app/shared/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<ProfileViewModel>(
      init: profileViewModel,
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Obx(() {
            if (vm.isProfileLoading && vm.profile.value == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (vm.profile.value == null && vm.errorMessage.value != null) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w(context)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        vm.errorMessage.value!,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.s14_w500(color: colors.textPrimary),
                      ),
                      SizedBox(height: 16.h(context)),
                      AppButton(
                        width: 180.w(context),
                        text: translation('retry'),
                        onPressed: vm.loadAll,
                      ),
                    ],
                  ),
                ),
              );
            }

            final profile = vm.profile.value;
            final user = profile?.user;
            final memberYear = vm.memberSinceYear();

            return RefreshIndicator(
              onRefresh: vm.loadAll,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: 18.w(context),
                  vertical: 14.h(context),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: InkWell(
                        onTap: vm.goToProfileDetails,
                        borderRadius: BorderRadius.circular(24.r(context)),
                        child: Container(
                          width: 42.r(context),
                          height: 42.r(context),
                          decoration: BoxDecoration(
                            color: colors.card,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: colors.shadow,
                                blurRadius: 12,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.settings_outlined,
                            size: 22.r(context),
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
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
                              color: context.appColors.accent,
                              width: 2.5,
                            ),
                          ),
                          child: ClipOval(
                            child: (user?.avatarUrl?.isNotEmpty ?? false)
                                ? Image.network(
                                    user!.avatarUrl!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        const _AvatarFallback(),
                                  )
                                : const _AvatarFallback(),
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
                                color: context.appColors.accent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colors.background,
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
                      style: AppTextStyle.s22_w600(color: colors.textPrimary),
                    ),
                    if (memberYear.isNotEmpty) ...[
                      SizedBox(height: 4.h(context)),
                      Text(
                        '${translation('member_since')}$memberYear',
                        style: AppTextStyle.s12_w400(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                    SizedBox(height: 22.h(context)),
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
                            color: Colors.black.withValues(alpha: 0.16),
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
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            iconWidget: SvgPicture.asset(
                              'assets/images/profile/Overlay.svg',
                              width: 44.r(context),
                              height: 44.r(context),
                            ),
                            value: AppFormatters.compactCount(
                              profile?.totalViews ?? 0,
                            ),
                            label: translation('total_views'),
                          ),
                        ),
                        SizedBox(width: 14.w(context)),
                        Expanded(
                          child: _StatCard(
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
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    Row(
                      children: [
                        Text(
                          translation('my_current_ads'),
                          style: AppTextStyle.s18_w600(
                            color: colors.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        if (vm.myAds.length > 3)
                          InkWell(
                            onTap: vm.toggleShowAllAds,
                            child: Text(
                              vm.showAllAds.value
                                  ? translation('show_less')
                                  : translation('view_all'),
                              style: AppTextStyle.s13_w600(
                                color: colors.accent,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 14.h(context)),
                    if (vm.isMyAdsLoading && vm.myAds.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.h(context)),
                        child: const CircularProgressIndicator(),
                      )
                    else if (vm.myAds.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.h(context)),
                        child: Text(
                          translation('no_ads_yet'),
                          style: AppTextStyle.s14_w400(
                            color: colors.textSecondary,
                          ),
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: vm.displayedAds.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: 12.h(context)),
                        itemBuilder: (context, index) => _MyAdItemCard(
                          ad: vm.displayedAds[index],
                          timeAgo: AppFormatters.timeAgo(
                            vm.displayedAds[index].createdAt,
                          ),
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
    required this.iconWidget,
    required this.value,
    required this.label,
  });

  final Widget iconWidget;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: EdgeInsets.all(16.r(context)),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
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
          Text(value, style: AppTextStyle.s20_w600(color: colors.textPrimary)),
          SizedBox(height: 4.h(context)),
          Text(
            label,
            style: AppTextStyle.s12_w400(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _MyAdItemCard extends StatelessWidget {
  const _MyAdItemCard({required this.ad, required this.timeAgo});

  final AdCardModel ad;
  final String timeAgo;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final statusStyle = _resolveStatusBadge(ad.status);

    return Container(
      padding: EdgeInsets.all(12.r(context)),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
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
                    errorBuilder: (_, __, ___) => const _AdImagePlaceholder(),
                  )
                : const _AdImagePlaceholder(),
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
                        style: AppTextStyle.s14_w600(color: colors.textPrimary),
                      ),
                    ),
                    SizedBox(width: 8.w(context)),
                    Text(
                      AppFormatters.price(
                        ad.price,
                        ad.currency,
                        withSymbol: true,
                      ),
                      style: AppTextStyle.s14_w800(color: colors.textPrimary),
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
                        color: colors.textSecondary,
                      ),
                      SizedBox(width: 4.w(context)),
                      Text(
                        timeAgo,
                        style: AppTextStyle.s11_w400(
                          color: colors.textSecondary,
                        ),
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
    switch ((status ?? '').toLowerCase()) {
      case 'active':
      case 'approved':
        return _StatusBadgeStyle(
          label: translation('ad_status_active'),
          bgColor: const Color(0xFFE6F0FF),
          textColor: const Color(0xFF2B6CB0),
        );
      case 'sold':
        return _StatusBadgeStyle(
          label: translation('ad_status_sold'),
          bgColor: const Color(0xFFE6F9ED),
          textColor: AppColors.success,
        );
      case 'rejected':
        return _StatusBadgeStyle(
          label: translation('ad_status_rejected'),
          bgColor: const Color(0xFFFDE8E8),
          textColor: AppColors.red,
        );
      default:
        return _StatusBadgeStyle(
          label: translation('ad_status_pending'),
          bgColor: const Color(0xFFFFF4DC),
          textColor: AppColors.warning,
        );
    }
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
  const _AvatarFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.appColors.accent.withValues(alpha: 0.12),
      child: Icon(Icons.person, size: 48.r(context), color: context.appColors.accent),
    );
  }
}

class _AdImagePlaceholder extends StatelessWidget {
  const _AdImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.r(context),
      height: 72.r(context),
      color: AppColors.secondary.withValues(alpha: 0.4),
      child: Icon(Icons.image_outlined, color: Colors.grey, size: 28.r(context)),
    );
  }
}
