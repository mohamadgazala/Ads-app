import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/colors/app_colors.dart';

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
        style: TextStyle(
          decoration: isUnderLine
              ? TextDecoration.underline
              : TextDecoration.none,
          fontSize: fontSize!.sp(context),
          decorationColor: AppColors.text,
          color: AppColors.text,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
