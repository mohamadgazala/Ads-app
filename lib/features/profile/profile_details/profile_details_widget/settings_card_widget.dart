import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';

class SettingsCard extends StatelessWidget {
  final String icon;
  final String title;
  final List<Widget> children;
  final bool? x;
  // (جديد) للضغط على ترويسة البطاقة (مثل تعديل المعلومات الشخصية)
  final VoidCallback? onHeaderTap;

  const SettingsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.x,
    this.onHeaderTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1C2233) : AppColors.white;
    final textColor = isDark ? AppColors.white : AppColors.black;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r(context)),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.08),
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
                Text(title, style: AppTextStyle.s18_w600(color: textColor)),
                const Spacer(),
                if (x ?? false)
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14.r(context),
                    color: textColor,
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
