import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String imagePath;
  final VoidCallback? onTap;

  const SocialButton({
    super.key,
    required this.text,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r(context)),
      child: Container(
        width: 168.w(context),
        height: 40.h(context),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border.all(color: colors.border, width: 1.w(context)),
          borderRadius: BorderRadius.circular(12.r(context)),
        ),
        child: Row(
          spacing: 10.w(context),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: AppTextStyle.s11_w400(color: colors.textPrimary),
            ),
            Image.asset(imagePath),
          ],
        ),
      ),
    );
  }
}
