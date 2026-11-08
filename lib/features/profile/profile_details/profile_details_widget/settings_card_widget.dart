import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

class SettingsCard extends StatelessWidget {
  final String icon;
  final String title;
  final List<Widget> children;
  final bool? x;

  const SettingsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.x,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(icon),
              SizedBox(width: 12.w(context)),
              Text(title, style: AppTextStyle.s18_w600(color: AppColors.black)),
              Spacer(),
              Icon((x ?? false) ? Icons.arrow_forward_ios : null, size: 14),
            ],
          ),
          SizedBox(height: 16.h(context)),
          ...children,
        ],
      ),
    );
  }
}
