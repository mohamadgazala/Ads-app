import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppTextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final bool underline;

  const AppTextButton({
    super.key,
    this.onPressed,
    required this.text,
    this.underline = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
      child: Text(
        text,
        style: underline
            ? AppTextStyle.s10_w400(color: AppColors.text).copyWith(
                decoration: TextDecoration.underline,
                decorationColor: AppColors.text,
              )
            : AppTextStyle.s10_w400(color: AppColors.text),
      ),
    );
  }
}
