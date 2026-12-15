import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';

class SettingsArrow extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final String icon;
  final Color? color;
  final String? lung;

  const SettingsArrow({
    super.key,
    required this.title,
    required this.onTap,
    this.color,
    required this.icon,
    this.lung,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultColor = isDark ? AppColors.white : AppColors.black;
    final itemColor = color ?? defaultColor;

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
