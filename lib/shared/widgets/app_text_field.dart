import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final String? prefixIconPath;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? errorText;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.hintText,
    this.prefixIconPath,
    this.suffixIcon,
    this.controller,
    this.errorText,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SizedBox(
      width: 354.w(context),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTextStyle.s14_w400(color: colors.textPrimary),
        decoration: InputDecoration(
          errorText: errorText,
          hintText: hintText,
          hintStyle: AppTextStyle.s12_w400(color: colors.textSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r(context)),
          ),
          prefixIcon: prefixIconPath == null
              ? null
              : Padding(
                  padding: EdgeInsets.all(8.0.r(context)),
                  child: Image.asset(
                    prefixIconPath!,
                    width: 23.r(context),
                    height: 23.r(context),
                  ),
                ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
