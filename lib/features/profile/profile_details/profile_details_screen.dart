import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_controller.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_widget/profile_dialogs.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_widget/settings_arrow_widget.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_widget/settings_card_widget.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileDetailsScreen extends StatelessWidget {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.white : AppColors.black;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;

    return GetBuilder<ProfileDetailsController>(
      // (قديم) init: loginController,
      // ليش علقته: الشاشة صار إلها كونترولر خاص فيها ProfileDetailsController بدل LoginController.
      init: profileDetailsController,
      builder: (controller) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Obx(() {
            if (controller.isProfileLoading && controller.user == null) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (controller.user == null &&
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
                        onPressed: controller.getProfile,
                      ),
                    ],
                  ),
                ),
              );
            }

            final user = controller.user;
            final memberYear = controller.memberSinceYear();

            return RefreshIndicator(
              onRefresh: controller.getProfile,
              color: AppColors.primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(18.r(context)),
                child: Column(
                  children: [
                    if (Navigator.canPop(context))
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.arrow_back_ios,
                            size: 20.r(context),
                            color: textColor,
                          ),
                        ),
                      ),
                    SizedBox(height: 8.h(context)),
                    _ProfileAvatarSection(
                      avatarUrl: user?.avatarUrl,
                      isUploading: controller.isAvatarUploading,
                      onEditTap: () =>
                          showChangeAvatarBottomSheet(context, controller),
                    ),
                    SizedBox(height: 12.h(context)),
                    Text(
                      user?.fullName ?? '',
                      style: AppTextStyle.s20_w600(color: textColor),
                    ),
                    if (memberYear.isNotEmpty) ...[
                      SizedBox(height: 4.h(context)),
                      Text(
                        '${translation('member_since')}$memberYear',
                        style: AppTextStyle.s12_w400(color: subtitleColor),
                      ),
                    ],
                    SizedBox(height: 28.h(context)),
                    SettingsCard(
                      x: true,
                      icon: 'assets/images/profile/sha5s.png',
                      title: translation('personal_info'),
                      onHeaderTap: controller.goToPersonalInformation,
                      children: [
                        Text(
                          translation('email_hint'),
                          style: AppTextStyle.s10_w400(color: subtitleColor),
                        ),
                        SizedBox(height: 6.h(context)),
                        Text(
                          (user?.email?.isNotEmpty ?? false)
                              ? user!.email!
                              : translation('not_added'),
                          style: AppTextStyle.s16_w400(color: textColor),
                        ),
                        SizedBox(height: 12.h(context)),
                        Text(
                          translation('phone_number'),
                          style: AppTextStyle.s10_w400(color: subtitleColor),
                        ),
                        SizedBox(height: 6.h(context)),
                        Text(
                          (user?.phone?.isNotEmpty ?? false)
                              ? user!.phone!
                              : translation('not_added'),
                          style: AppTextStyle.s16_w400(color: textColor),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    SettingsCard(
                      icon: 'assets/images/profile/Background.png',
                      title: translation('preferences'),
                      children: [
                        Text(
                          translation('notifications'),
                          style: AppTextStyle.s10_w400(color: subtitleColor),
                        ),
                        SizedBox(height: 8.h(context)),
                        SettingsArrow(
                          title: translation('customize_notifications'),
                          onTap: controller.goToNotificationsManagement,
                          icon: 'assets/images/profile/notification 1.png',
                        ),
                        SizedBox(height: 8.h(context)),
                        Text(
                          translation('appearance'),
                          style: AppTextStyle.s10_w400(color: subtitleColor),
                        ),
                        SizedBox(height: 8.h(context)),
                        InkWell(
                          onTap: () =>
                              showLanguageBottomSheet(context, controller),
                          borderRadius: BorderRadius.circular(8.r(context)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 10.h(context),
                              horizontal: 5.w(context),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/profile/language 1.png',
                                ),
                                SizedBox(width: 10.w(context)),
                                Text(
                                  translation('language'),
                                  style: AppTextStyle.s14_w500(
                                    color: textColor,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  controller.currentLanguageLabel,
                                  style: AppTextStyle.s14_w500(
                                    color: isDark
                                        ? AppColors.text
                                        : AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 6.h(context),
                            horizontal: 5.w(context),
                          ),
                          child: Row(
                            children: [
                              Image.asset('assets/images/profile/moon 1.png'),
                              SizedBox(width: 10.w(context)),
                              Text(
                                translation('dark_mode'),
                                style: AppTextStyle.s14_w500(color: textColor),
                              ),
                              const Spacer(),
                              Switch(
                                value: controller.themeService.isDarkMode.value,
                                onChanged: controller.isUpdatingSettings
                                    ? null
                                    : controller.toggleDarkMode,
                                activeColor: AppColors.white,
                                activeTrackColor: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    SettingsCard(
                      icon: 'assets/images/profile/der3.png',
                      title: translation('security_and_privacy'),
                      children: [
                        SettingsArrow(
                          title: translation('usage_policy'),
                          onTap: controller.openPrivacyPolicy,
                          icon: 'assets/images/profile/security-safe 1.png',
                        ),
                        SettingsArrow(
                          title: translation('terms_and_conditions'),
                          onTap: controller.openTermsAndConditions,
                          icon: 'assets/images/profile/security-user 1.png',
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    SettingsCard(
                      icon: 'assets/images/profile/siting.png',
                      title: translation('account_settings'),
                      children: [
                        SettingsArrow(
                          title: translation('logout_button'),
                          onTap: () =>
                              showLogoutConfirmationDialog(context, controller),
                          icon: 'assets/images/profile/logout-3 1.png',
                        ),
                        SettingsArrow(
                          title: translation('delete_account'),
                          onTap: () => showDeleteAccountConfirmationDialog(
                            context,
                            controller,
                          ),
                          icon: 'assets/images/profile/delete-2 1.png',
                          color: AppColors.red,
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h(context)),
                    Text(
                      'v2.4.0',
                      style: AppTextStyle.s12_w400(color: subtitleColor),
                    ),
                    SizedBox(height: 12.h(context)),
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

class _ProfileAvatarSection extends StatelessWidget {
  const _ProfileAvatarSection({
    required this.avatarUrl,
    required this.isUploading,
    required this.onEditTap,
  });

  final String? avatarUrl;
  final bool isUploading;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatarUrl != null && avatarUrl!.isNotEmpty;

    return GestureDetector(
      onTap: isUploading ? null : onEditTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 108.r(context),
            height: 108.r(context),
            padding: EdgeInsets.all(4.r(context)),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2.5),
            ),
            child: ClipOval(
              child: hasAvatar
                  ? Image.network(
                      avatarUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _AvatarPlaceholder(),
                    )
                  : _AvatarPlaceholder(),
            ),
          ),
          if (isUploading)
            Container(
              width: 100.r(context),
              height: 100.r(context),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.45),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.white,
                ),
              ),
            ),
          PositionedDirectional(
            bottom: 2.r(context),
            end: 2.r(context),
            child: SvgPicture.asset(
              'assets/images/profile/Background+Border.svg',
              width: 30.r(context),
              height: 30.r(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary.withOpacity(0.12),
      child: Icon(
        Icons.person,
        size: 48.r(context),
        color: AppColors.primary,
      ),
    );
  }
}
