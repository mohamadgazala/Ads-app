import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:flutter/material.dart';

class AdActionButton extends StatelessWidget {
  const AdActionButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.enabled = true,
    this.secondary = false,
    this.width,
  });
  final String text;
  final VoidCallback onPressed;
  final bool enabled;
  final bool secondary;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: !enabled,
      child: AppButton(
        text: text,
        width: width,
        onPressed: onPressed,
        backgroundColor:
            secondary || !enabled ? AppColors.secondary : AppColors.primary,
        textColor: secondary ? AppColors.black : AppColors.white,
      ),
    );
  }
}

class AdChoice extends StatelessWidget {
  const AdChoice({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r(context)),
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
            horizontal: 12.w(context),
            vertical: 9.h(context),
          ),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(10.r(context)),
            border: Border.all(color: AppColors.secondary),
          ),
          child: Text(
            text,
            style: AppTextStyle.s12_w500(
              color: selected ? AppColors.white : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}

Future<bool> confirmAdAction(BuildContext context, String messageKey) async {
  final result = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text(
            translation('general_attention'),
            style: AppTextStyle.s16_w600(color: AppColors.black),
          ),
          content: Text(
            translation(messageKey),
            maxLines: 8,
            style: AppTextStyle.s14_w400(color: AppColors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(
                translation('general_cancel'),
                style: AppTextStyle.s14_w500(color: AppColors.primary),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(
                translation('general_confirm'),
                style: AppTextStyle.s14_w500(color: AppColors.primary),
              ),
            ),
          ],
        ),
  );
  return result == true;
}
