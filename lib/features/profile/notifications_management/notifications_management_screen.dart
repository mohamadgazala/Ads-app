import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_controller.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsManagementScreen extends StatelessWidget {
  const NotificationsManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.white : AppColors.black;
    final cardColor = isDark ? const Color(0xFF1C2233) : AppColors.white;

    return GetBuilder<NotificationsManagementController>(
      init: notificationsManagementController,
      builder: (controller) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w(context)),
            child: Column(
              children: [
                SizedBox(height: 16.h(context)),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 20.r(context),
                        color: textColor,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        translation('customize_notifications'),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.s18_w600(color: textColor),
                      ),
                    ),
                    SizedBox(width: 48.w(context)),
                  ],
                ),
                SizedBox(height: 24.h(context)),
                Expanded(
                  child: Obx(() {
                    if (controller.isFetching &&
                        controller.settings.value == null) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    final current = controller.settings.value;
                    if (current == null) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              controller.errorMessage.value ??
                                  translation('something_went_wrong'),
                              textAlign: TextAlign.center,
                              style: AppTextStyle.s14_w500(color: textColor),
                            ),
                            SizedBox(height: 16.h(context)),
                            AppButton(
                              width: 180.w(context),
                              text: translation('retry'),
                              onPressed: controller.getNotificationSettings,
                            ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: controller.getNotificationSettings,
                      color: AppColors.primary,
                      child: ListView(
                        children: [
                          _NotificationToggleSection(
                            sectionTitle: translation(
                              'notification_messages_title',
                            ),
                            description: translation(
                              'notification_messages_desc',
                            ),
                            value: current.messages,
                            onChanged: controller.isUpdating.value
                                ? null
                                : controller.toggleMessages,
                            textColor: textColor,
                            cardColor: cardColor,
                            isDark: isDark,
                          ),
                          SizedBox(height: 20.h(context)),
                          _NotificationToggleSection(
                            sectionTitle: translation(
                              'notification_ad_status_title',
                            ),
                            description: translation(
                              'notification_ad_status_desc',
                            ),
                            value: current.adStatus,
                            onChanged: controller.isUpdating.value
                                ? null
                                : controller.toggleAdStatus,
                            textColor: textColor,
                            cardColor: cardColor,
                            isDark: isDark,
                          ),
                          SizedBox(height: 20.h(context)),
                          _NotificationToggleSection(
                            sectionTitle: translation(
                              'notification_marketing_title',
                            ),
                            description: translation(
                              'notification_marketing_desc',
                            ),
                            value: current.marketing,
                            onChanged: controller.isUpdating.value
                                ? null
                                : controller.toggleMarketing,
                            textColor: textColor,
                            cardColor: cardColor,
                            isDark: isDark,
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationToggleSection extends StatelessWidget {
  const _NotificationToggleSection({
    required this.sectionTitle,
    required this.description,
    required this.value,
    required this.onChanged,
    required this.textColor,
    required this.cardColor,
    required this.isDark,
  });

  final String sectionTitle;
  final String description;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color textColor;
  final Color cardColor;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w(context)),
          child: Text(
            sectionTitle,
            style: AppTextStyle.s16_w600(color: textColor),
          ),
        ),
        SizedBox(height: 10.h(context)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: 16.w(context),
            vertical: 12.h(context),
          ),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(14.r(context)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.25 : 0.06),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  description,
                  maxLines: 2,
                  style: AppTextStyle.s14_w400(color: textColor),
                ),
              ),
              SizedBox(width: 12.w(context)),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: AppColors.white,
                activeTrackColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
