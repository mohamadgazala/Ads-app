import 'package:flutter/material.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
//import 'package:Ads_app/core/colors/app_colors.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final String? prefixIconpath;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? errorText;
  final String? Function(String?)? validator;
  final bool obscureText;

  const AppTextField({
    super.key,
    required this.hintText,
    this.prefixIconpath,
    this.suffixIcon,
    this.controller,
    this.errorText,
    this.validator,
    this.obscureText = false,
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
        decoration: InputDecoration(
          errorText: errorText,
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w400,
            fontSize: 12.sp(context),
            color: Colors.grey,
          ),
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
