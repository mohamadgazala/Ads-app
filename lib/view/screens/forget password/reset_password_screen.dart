import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/view/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/shared/widget/widgets.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: forgetPasswordController,
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: controller.resestformKey,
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
                      style: AppTextStyle.s16_w700(color: AppColors.black),
                    ),
                    SizedBox(height: 7.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation(
                            'We sent a 6-digit verification code to ',
                          ),
                          style: AppTextStyle.s12_w400(color: AppColors.black),
                        ),
                        SizedBox(width: 3.w(context)),
                        Text(
                          controller.emailController.text,
                          style: AppTextStyle.s12_w700(color: AppColors.black),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h(context)),

                    Text(
                      translation(
                        'enter the code along with your new password.',
                      ),
                      style: AppTextStyle.s12_w400(color: AppColors.black),
                    ),
                    SizedBox(height: 30.h(context)),

                    ///Directionality(
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: MaterialPinField(
                        length: controller.codeLength,
                        pinController: controller.pinController,
                        theme: MaterialPinTheme(
                          shape: MaterialPinShape.outlined,
                          cellSize: Size(45.w(context), 45.h(context)),
                          spacing: 15.w(context),
                          borderRadius: BorderRadius.circular(10.r(context)),
                          fillColor: AppColors.white,
                          borderColor: AppColors.secondary,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h(context)),
                    Row(
                      children: [
                        SizedBox(width: 15.w(context)),
                        Obx(
                          () => controller.canResend
                              ? Row(
                                  children: [
                                    Text(
                                      translation("Didn't_receive_the_code?"),
                                      style: AppTextStyle.s10_w400(
                                        color: AppColors.black,
                                      ),
                                    ),
                                    AppTextButton(
                                      text: translation('resend_code'),
                                      underline: true,
                                      onPressed: controller.isLoading
                                          ? null
                                          : controller.resendCode,
                                    ),
                                  ],
                                )
                              : Text(
                                  '${translation('resend_after')} ${controller.timerText}',
                                  style: AppTextStyle.s12_w500(
                                    color: AppColors.black,
                                  ),
                                ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h(context)),
                    Divider(color: AppColors.secondary),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: controller.passwordController,
                        hintText: translation('new_password_hint'),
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
                        hintText: translation('confirm_new_password_hint'),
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

                    SizedBox(height: 45.h(context)),
                    Obx(
                      () => controller.isLoading
                          ? CircularProgressIndicator()
                          : AppButton(
                              text: translation('save_passwoerd'),
                              onPressed: controller.resetpassword,
                            ),
                    ),

                    SizedBox(height: 60.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation('you_remamber_your_password'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                          ),
                        ),
                        SizedBox(width: 5.w(context)),
                        AppTextButton(
                          text: translation('login'),
                          onPressed: controller.gotologinscreen,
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
