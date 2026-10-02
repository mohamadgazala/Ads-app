import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/colors/app_colors.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String imagepath;
  final Function()? onTap;

  const SocialButton({
    super.key,
    required this.text,
    required this.imagepath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 168.w(context),
        height: 40.h(context),
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.secondary, width: 1.w(context)),
          borderRadius: BorderRadius.circular(12.r(context)),
        ),
        child: Row(
          spacing: 10.w(context),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
                fontSize: 11.sp(context),
                color: AppColors.black,
              ),
            ),
            Image.asset(imagepath),
          ],
        ),
      ),
    );
  }
}
