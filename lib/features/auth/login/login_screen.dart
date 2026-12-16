import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/validators/app_validators.dart';
import 'package:Ads_app/features/auth/login/login_view_model.dart';
import 'package:Ads_app/shared/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GetBuilder<LoginViewModel>(
      init: loginViewModel,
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
                      translation('login_title'),
                      style: AppTextStyle.s16_w700(color: colors.textPrimary),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation('login_subtitle'),
                      style: AppTextStyle.s12_w400(color: colors.textSecondary),
                    ),
                    SizedBox(height: 51.h(context)),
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
                        validator: AppValidators.loginPassword,
                      ),
                    ),
                    SizedBox(height: 10.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AppTextButton(
                          text: translation('forgot_password'),
                          onPressed: vm.goToForgetPassword,
                        ),
                        SizedBox(width: 14.w(context)),
                      ],
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => vm.isLoading
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: translation('login_button'),
                              onPressed: vm.login,
                            ),
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      children: [
                        Expanded(child: Divider(color: colors.divider)),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w(context),
                          ),
                          child: Text(
                            translation('or_continue_with'),
                            style: AppTextStyle.s13_w400(
                              color: colors.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: colors.divider)),
                      ],
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SocialButton(
                          text: translation('apple_button'),
                          imagePath: 'assets/images/apple.png',
                        ),
                        SizedBox(width: 18.w(context)),
                        SocialButton(
                          text: translation('google_button'),
                          imagePath: 'assets/images/google.png',
                          onTap: vm.loginWithGoogle,
                        ),
                      ],
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation('no_account'),
                          style: AppTextStyle.s10_w400(
                            color: colors.textPrimary,
                          ),
                        ),
                        AppTextButton(
                          text: translation('create_account'),
                          onPressed: vm.goToCreateAccount,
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
