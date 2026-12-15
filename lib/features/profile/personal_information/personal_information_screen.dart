import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_controller.dart';
import 'package:Ads_app/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key, this.initialUser});

  final UserModel? initialUser;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.white : AppColors.black;
    final borderColor = isDark ? Colors.white24 : const Color(0xFF9AA3B2);

    return GetBuilder<PersonalInformationController>(
      init: personalInformationController..initWithUser(initialUser),
      builder: (controller) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w(context)),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  SizedBox(height: 16.h(context)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(
                          Icons.arrow_back_ios,
                          size: 20.r(context),
                          color: textColor,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          translation('personal_info'),
                          textAlign: TextAlign.center,
                          style: AppTextStyle.s18_w600(color: textColor),
                        ),
                      ),
                      SizedBox(width: 48.w(context)),
                    ],
                  ),
                  SizedBox(height: 28.h(context)),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _PersonalInfoField(
                            label: translation('full_name_hint'),
                            icon: Icons.person_outline,
                            controller: controller.fullNameController,
                            textColor: textColor,
                            borderColor: borderColor,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return translation('full_name_required');
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 22.h(context)),
                          _PersonalInfoField(
                            label: translation('email_hint'),
                            icon: Icons.mail_outline,
                            controller: controller.emailController,
                            keyboardType: TextInputType.emailAddress,
                            textColor: textColor,
                            borderColor: borderColor,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return translation('email_required');
                              }
                              if (!controller.emailReq.hasMatch(value.trim())) {
                                return translation('email_invalid');
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 22.h(context)),
                          _PersonalInfoField(
                            label: translation('phone_number'),
                            icon: Icons.phone_outlined,
                            controller: controller.phoneController,
                            keyboardType: TextInputType.phone,
                            textColor: textColor,
                            borderColor: borderColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h(context)),
                  Obx(
                    () => controller.isSaving
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 20.h(context)),
                            child: const CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(bottom: 20.h(context)),
                            child: AppButton(
                              height: 48.h(context),
                              text: translation('general_save'),
                              onPressed: controller.savePersonalInfo,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonalInfoField extends StatelessWidget {
  const _PersonalInfoField({
    required this.label,
    required this.icon,
    required this.controller,
    required this.textColor,
    required this.borderColor,
    this.validator,
    this.keyboardType,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final Color textColor;
  final Color borderColor;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      style: AppTextStyle.s14_w500(color: textColor),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTextStyle.s13_w400(color: borderColor),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIcon: Icon(icon, color: borderColor, size: 22.r(context)),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14.w(context),
          vertical: 16.h(context),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r(context)),
          borderSide: BorderSide(color: borderColor, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r(context)),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r(context)),
          borderSide: const BorderSide(color: AppColors.red, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r(context)),
          borderSide: const BorderSide(color: AppColors.red, width: 1.6),
        ),
      ),
    );
  }
}
