import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CategoryWidget extends StatelessWidget {
  String? category;
  bool select;
  CategoryWidget({super.key, this.category, required this.select});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w(context),
      height: 30.h(context),
      decoration: BoxDecoration(
        // shape: BoxShape.circle,
        // (قديم) Radius.circular(14.r(context))
        borderRadius: BorderRadius.all(Radius.circular(8.r(context))),
        border: Border.all(color: AppColors.secondary),
        color: !select ? AppColors.secondary : AppColors.primary,
      ),
      // (قديم) margin: EdgeInsets.all(10),
      margin: EdgeInsetsDirectional.only(
        top: 10,
        bottom: 10,
        end: 10.w(context),
      ),
      alignment: Alignment.center,
      child: Text(
        category ?? "",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyle.s12_w700(
          color: select ? AppColors.white : AppColors.black,
        ),
      ),
    );
  }
}
