import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/colors/app_colors.dart';

class AppButton extends StatelessWidget {
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final String text;
  final Color? textColor;
  final Function onPressed;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = AppColors.primary,
    this.width,
    this.height,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => onPressed(),

      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        disabledBackgroundColor: Colors.grey,
        fixedSize: Size(width ?? 354.w(context), height ?? 40.h(context)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r(context)),
        ),
      ),

      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w400,
          fontSize: 15.sp(context),
          color: AppColors.white,
        ),
      ),
    );
  }
}
