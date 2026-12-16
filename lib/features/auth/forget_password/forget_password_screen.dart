import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/validators/app_validators.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_view_model.dart';
import 'package:Ads_app/shared/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<ForgetPasswordViewModel>(
      init: forgetPasswordViewModel,
      builder: (vm) => Scaffold(
        backgroundColor: colors.background,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: vm.forgetFormKey,
                child: Column(
                  children: [
                    SizedBox(height: 52.h(context)),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 86.w(context),
                      height: 86.h(context),
                    ),
                    SizedBox(height: 10.h(context)),
                    Text(
                      translation('password_recavery'),
                      style: AppTextStyle.s16_w700(color: colors.textPrimary),
                    ),
                    SizedBox(height: 7.h(context)),
                    Text(
                      translation(
                        'Enter_your_email_address_and we_will_send_you_a_6-digit_verification_code',
                      ),
                      textAlign: TextAlign.center,
                      style: AppTextStyle.s12_w400(color: colors.textSecondary),
                    ),
                    SizedBox(height: 50.h(context)),
                    AppTextField(
                      controller: vm.emailController,
                      hintText: translation('email_hint'),
                      prefixIconPath: 'assets/images/email.png',
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                    ),
                    SizedBox(height: 255.h(context)),
                    Obx(
                      () => vm.isLoading
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: translation('send_code'),
                              onPressed: vm.forgetPassword,
                            ),
                    ),
                    SizedBox(height: 60.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation('you_remamber_your_password'),
                          style: AppTextStyle.s10_w400(
                            color: colors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 5.w(context)),
                        AppTextButton(
                          text: translation('login'),
                          onPressed: vm.goToLogin,
                          underline: true,
                        ),
                      ],
                    ),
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
