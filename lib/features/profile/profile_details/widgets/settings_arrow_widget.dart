import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class SettingsArrow extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final String icon;
  final Color? color;

  const SettingsArrow({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final itemColor = color ?? context.appColors.textPrimary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r(context)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h(context),
          horizontal: 5.w(context),
        ),
        child: Row(
          children: [
            Image.asset(icon),
            SizedBox(width: 10.w(context)),
            Text(title, style: AppTextStyle.s14_w500(color: itemColor)),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 14.r(context),
              color: itemColor,
            ),
          ],
        ),
      ),
    );
  }
}
