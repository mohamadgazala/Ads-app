import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/validators/app_validators.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_view_model.dart';
import 'package:Ads_app/shared/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key, this.initialUser});

  final UserModel? initialUser;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<PersonalInformationViewModel>(
      init: personalInformationViewModel,
      // مرة وحدة عند فتح الشاشة (لو حطيناها بـ build كانت بتمسح اللي كتبه المستخدم كل ما يفتح الكيبورد)
      initState: (state) => state.controller?.initWithUser(initialUser),
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w(context)),
            child: Form(
              key: vm.formKey,
              child: Column(
                children: [
                  SizedBox(height: 16.h(context)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: vm.goBack,
                        icon: Icon(
                          Icons.arrow_back_ios,
                          size: 20.r(context),
                          color: colors.textPrimary,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          translation('personal_info'),
                          textAlign: TextAlign.center,
                          style: AppTextStyle.s18_w600(
                            color: colors.textPrimary,
                          ),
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
                            controller: vm.fullNameController,
                            validator: (v) => AppValidators.requiredField(
                              v,
                              'full_name_required',
                            ),
                          ),
                          SizedBox(height: 22.h(context)),
                          _PersonalInfoField(
                            label: translation('email_hint'),
                            icon: Icons.mail_outline,
                            controller: vm.emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: AppValidators.email,
                          ),
                          SizedBox(height: 22.h(context)),
                          _PersonalInfoField(
                            label: translation('phone_number'),
                            icon: Icons.phone_outlined,
                            controller: vm.phoneController,
                            keyboardType: TextInputType.phone,
                            validator: AppValidators.optionalPhone,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h(context)),
                  Obx(
                    () => vm.isSaving
                        ? Padding(
                            padding: EdgeInsets.only(bottom: 20.h(context)),
                            child: const CircularProgressIndicator(),
                          )
                        : Padding(
                            padding: EdgeInsets.only(bottom: 20.h(context)),
                            child: AppButton(
                              height: 48.h(context),
                              text: translation('general_save'),
                              onPressed: vm.savePersonalInfo,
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
    this.validator,
    this.keyboardType,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      style: AppTextStyle.s14_w500(color: colors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefixIcon: Icon(icon, color: colors.textSecondary, size: 22.r(context)),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 14.w(context),
          vertical: 16.h(context),
        ),
      ),
    );
  }
}
