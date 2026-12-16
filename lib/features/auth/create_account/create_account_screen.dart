import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/validators/app_validators.dart';
import 'package:Ads_app/features/auth/create_account/create_account_view_model.dart';
import 'package:Ads_app/shared/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<CreateAccountViewModel>(
      init: createAccountViewModel,
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: vm.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 52.h(context)),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 86.w(context),
                      height: 86.h(context),
                    ),
                    SizedBox(height: 19.h(context)),
                    Text(
                      translation('create_account_title'),
                      style: AppTextStyle.s16_w700(color: colors.textPrimary),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation('create_account_subtitle'),
                      style: AppTextStyle.s12_w400(color: colors.textSecondary),
                    ),
                    SizedBox(height: 51.h(context)),
                    AppTextField(
                      controller: vm.fullNameController,
                      hintText: translation('full_name_hint'),
                      prefixIconPath: 'assets/images/user.png',
                      validator: (v) =>
                          AppValidators.requiredField(v, 'full_name_required'),
                    ),
                    SizedBox(height: 30.h(context)),
                    AppTextField(
                      controller: vm.emailController,
                      hintText: translation('email_hint'),
                      prefixIconPath: 'assets/images/email.png',
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: vm.passwordController,
                        hintText: translation('password_hint'),
                        prefixIconPath: 'assets/images/lock.png',
                        obscureText: !vm.isPasswordVisible.value,
                        suffixIcon: InkWell(
                          onTap: vm.togglePasswordVisibility,
                          child: Icon(
                            vm.isPasswordVisible.value
                                ? Icons.remove_red_eye
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: AppValidators.strongPassword,
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: vm.confirmPasswordController,
                        hintText: translation('confirm_password_hint'),
                        prefixIconPath: 'assets/images/lock.png',
                        obscureText: !vm.isConfirmPasswordVisible.value,
                        suffixIcon: InkWell(
                          onTap: vm.toggleConfirmPasswordVisibility,
                          child: Icon(
                            vm.isConfirmPasswordVisible.value
                                ? Icons.remove_red_eye
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: (v) => AppValidators.confirmPassword(
                          v,
                          vm.passwordController.text,
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => vm.isLoading
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: translation('create_account_button'),
                              onPressed: vm.createAccount,
                            ),
                    ),
                    SizedBox(height: 60.h(context)),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4,
                      children: [
                        Text(
                          translation('by_continuing_you_agree'),
                          style: AppTextStyle.s10_w400(
                            color: colors.textSecondary,
                          ),
                        ),
                        AppTextButton(
                          text: translation('terms_conditions'),
                          onPressed: () => vm.openWebPage(
                            vm.termsUrl,
                            translation('terms_and_conditions'),
                          ),
                          underline: true,
                        ),
                        Text(
                          translation('and_text'),
                          style: AppTextStyle.s10_w400(
                            color: colors.textSecondary,
                          ),
                        ),
                        AppTextButton(
                          text: translation('privacy_policy'),
                          onPressed: () => vm.openWebPage(
                            vm.privacyUrl,
                            translation('privacy_policy'),
                          ),
                          underline: true,
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h(context)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
