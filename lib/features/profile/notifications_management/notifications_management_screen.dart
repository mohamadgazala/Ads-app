import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_view_model.dart';
import 'package:Ads_app/shared/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsManagementScreen extends StatelessWidget {
  const NotificationsManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<NotificationsManagementViewModel>(
      init: notificationsManagementViewModel,
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w(context)),
            child: Column(
              children: [
                SizedBox(height: 16.h(context)),
                Row(
                  children: [
                    IconButton(
                      onPressed: vm.goBack,
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 20.r(context),
                        color: colors.textPrimary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        translation('customize_notifications'),
                        textAlign: TextAlign.center,
                        style: AppTextStyle.s18_w600(color: colors.textPrimary),
                      ),
                    ),
                    SizedBox(width: 48.w(context)),
                  ],
                ),
                SizedBox(height: 24.h(context)),
                Expanded(
                  child: Obx(() {
                    if (vm.isFetching && vm.settings.value == null) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    final current = vm.settings.value;
                    if (current == null) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              vm.errorMessage.value ??
                                  translation('something_went_wrong'),
                              textAlign: TextAlign.center,
                              style: AppTextStyle.s14_w500(
                                color: colors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 16.h(context)),
                            AppButton(
                              width: 180.w(context),
                              text: translation('retry'),
                              onPressed: vm.getNotificationSettings,
                            ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: vm.getNotificationSettings,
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
                            onChanged: vm.isUpdating.value
                                ? null
                                : vm.toggleMessages,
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
                            onChanged: vm.isUpdating.value
                                ? null
                                : vm.toggleAdStatus,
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
                            onChanged: vm.isUpdating.value
                                ? null
                                : vm.toggleMarketing,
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
  });

  final String sectionTitle;
  final String description;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w(context)),
          child: Text(
            sectionTitle,
            style: AppTextStyle.s16_w600(color: colors.textPrimary),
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
            color: colors.card,
            borderRadius: BorderRadius.circular(14.r(context)),
            boxShadow: [
              BoxShadow(
                color: colors.shadow,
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
                  style: AppTextStyle.s14_w400(color: colors.textPrimary),
                ),
              ),
              SizedBox(width: 12.w(context)),
              Switch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ],
    );
  }
}
