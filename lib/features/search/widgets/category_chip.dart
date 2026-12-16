import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.w(context),
        height: 30.h(context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.r(context))),
          border: Border.all(
            color: isSelected ? AppColors.primary : colors.border,
          ),
          color: isSelected ? AppColors.primary : colors.chipUnselected,
        ),
        margin: EdgeInsetsDirectional.only(
          top: 10,
          bottom: 10,
          end: 10.w(context),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.s12_w700(
            color: isSelected ? AppColors.white : colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
