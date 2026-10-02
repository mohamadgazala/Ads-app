import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widget/widgets.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = createAccountController;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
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
                      style: TextStyle(
                        fontSize: 16.sp(context),
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation('create_account_subtitle'),
                      style: TextStyle(
                        fontSize: 12.sp(context),
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w400,
                        color: AppColors.secondary,
                      ),
                    ),
                    SizedBox(height: 51.h(context)),
                    AppTextField(
                      controller: controller.fullNameController,
                      hintText: translation('full_name_hint'),
                      prefixIconpath: 'assets/images/user.png',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return translation('full_name_required');
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30.h(context)),
                    AppTextField(
                      controller: controller.emailController,
                      hintText: translation('email_hint'),
                      prefixIconpath: 'assets/images/email.png',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return translation('email_required');
                        }
                        if (!controller.emailReq.hasMatch(value)) {
                          return translation('email_invalid');
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: controller.passwordController,
                        hintText: translation('password_hint'),
                        prefixIconpath: 'assets/images/lock.png',
                        obscureText: !controller.showPassword.value,
                        suffixIcon: InkWell(
                          onTap: controller.toggleShowPassword,
                          child: Icon(
                            controller.showPassword.value
                                ? Icons.remove_red_eye
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return translation('password_required');
                          }
                          if (!controller.passwordReq.hasMatch(value)) {
                            return translation('password_requirements');
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: controller.confirmPasswordController,
                        hintText: translation('confirm_password_hint'),
                        prefixIconpath: 'assets/images/lock.png',
                        obscureText: !controller.showConfirmPassword.value,
                        suffixIcon: InkWell(
                          onTap: controller.toggleShowConfirmPassword,
                          child: Icon(
                            controller.showConfirmPassword.value
                                ? Icons.remove_red_eye
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return translation('confirm_password_required');
                          }
                          if (value != controller.passwordController.text) {
                            return translation('passwords_not_match');
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => controller.isLoading
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: translation('create_account_button'),
                              onPressed: controller.createAccount,
                            ),
                    ),
                    SizedBox(height: 60.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation('by_continuing_you_agree'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                            color: AppColors.secondary,
                          ),
                        ),
                        AppTextButton(
                          text: translation('terms_conditions'),
                          onPressed: controller.opentermsurl,
                          underline: true,
                        ),
                        Text(
                          translation('and_text'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                            color: AppColors.secondary,
                          ),
                        ),
                        AppTextButton(
                          text: translation('privacy_policy'),
                          onPressed: controller.openprivacyurl,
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
