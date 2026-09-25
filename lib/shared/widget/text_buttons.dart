import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/Style/app_text_style.dart';

class TextButtons extends StatelessWidget {
  final Widget? widget;
  final num? fontSize;
  final String text;
  final bool isUnderLine;

  const TextButtons({
    super.key,
    this.widget,
    required this.text,
    this.fontSize = 10,
    this.isUnderLine = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => widget ?? Text('error')),
        );
      },
      child: Text(
        text,
        style: AppTextStyle.s10_w400(color: AppColors.text).copyWith(
          fontSize: fontSize!.toDouble(),
          decoration: isUnderLine ? TextDecoration.underline : TextDecoration.none,
          decorationColor: AppColors.text,
        ),
      ),
    );
  }
}
