import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class SettingsCard extends StatelessWidget {
  final String icon;
  final String title;
  final List<Widget> children;
  final bool showArrow;
  final VoidCallback? onHeaderTap;

  const SettingsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.showArrow = false,
    this.onHeaderTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r(context)),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onHeaderTap,
            borderRadius: BorderRadius.circular(8.r(context)),
            child: Row(
              children: [
                Image.asset(icon),
                SizedBox(width: 12.w(context)),
                Text(
                  title,
                  style: AppTextStyle.s18_w600(color: colors.textPrimary),
                ),
                const Spacer(),
                if (showArrow)
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14.r(context),
                    color: colors.textPrimary,
                  ),
              ],
            ),
          ),
          SizedBox(height: 16.h(context)),
          ...children,
        ],
      ),
    );
  }
}
