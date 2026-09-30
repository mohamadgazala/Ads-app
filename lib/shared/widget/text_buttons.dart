import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

class AppTextButton extends StatelessWidget {
  final Widget? widget;
  final num? fontSize;
  final String text;
  final bool isUnderLine;

  const AppTextButton({
    super.key,
    this.widget,
    required this.text,
    this.fontSize = 10,
    this.isUnderLine = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => widget ?? const Text('error'));
      },
      child: Text(
        text,
        style: AppTextStyle.s11_w400(color: AppColors.textsi).copyWith(
          fontSize: fontSize!.toDouble(),
          decoration: isUnderLine
              ? TextDecoration.underline
              : TextDecoration.none,
          decorationColor: AppColors.textsi,
        ),
      ),
    );
  }
}
