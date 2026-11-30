import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';

class AdSelectionCard extends StatelessWidget {
  const AdSelectionCard({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.url,
    this.isGovernorate = false,
  });
  final String label;
  final String? url;
  final bool selected;
  final VoidCallback onTap;
  final bool isGovernorate;

  @override
  Widget build(BuildContext context) {
    final Widget fallback =
        isGovernorate
            ? Image.asset(
              'assets/images/governorate_placeholder.png',
              fit: BoxFit.contain,
            )
            : const Icon(Icons.category_outlined, color: AppColors.primary);
    Widget image = fallback;
    if (url != null && url!.trim().isNotEmpty) {
      image = Image.network(
        url!,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) => fallback,
        loadingBuilder:
            (context, child, progress) => progress == null ? child : fallback,
      );
    }
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: AppColors.white,
        elevation: isGovernorate ? 1 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r(context)),
          side: BorderSide(
            color: selected ? AppColors.primary : AppColors.secondary,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(5.r(context)),
            child: Row(
              children: [
                SizedBox(
                  width: 26.w(context),
                  height: 38.h(context),
                  child: image,
                ),
                SizedBox(width: 4.w(context)),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 2,
                    style: AppTextStyle.s12_w500(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
