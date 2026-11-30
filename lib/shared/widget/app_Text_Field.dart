import 'package:Ads_app/core/Style/app_text_style.dart';
// (جديد)
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final String? prefixIconpath;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? errorText;
  final String? Function(String?)? validator;
  final bool obscureText;
  // (جديد) اختيارية حتى تضل الشاشات القديمة بنفس السلوك.
  final int maxLines;
  final TextInputType? keyboardType;
  final String? labelText;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    required this.hintText,
    this.prefixIconpath,
    this.suffixIcon,
    this.controller,
    this.errorText,
    this.validator,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType,
    this.labelText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 354.w(context),
      // height: 45.h(context),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        // (جديد) إخفاء كلمة السر لازم يضل بسطر واحد.
        maxLines: obscureText ? 1 : maxLines,
        keyboardType: keyboardType,
        onChanged: onChanged,
        decoration: InputDecoration(
          errorText: errorText,
          hintText: hintText,
          labelText: labelText,
          labelStyle: AppTextStyle.s12_w400(color: AppColors.secondary),
          hintStyle: AppTextStyle.s12_w400(color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r(context)),
          ),
          prefixIcon: prefixIconpath == null
              ? null
              : Padding(
                  padding: EdgeInsets.all(8.0.r(context)),
                  child: Image.asset(
                    prefixIconpath!,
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
