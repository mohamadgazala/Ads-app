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
import 'package:pin_code_fields/pin_code_fields.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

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
                key: vm.resetFormKey,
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
                    Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          translation('We sent a 6-digit verification code to '),
                          style: AppTextStyle.s12_w400(
                            color: colors.textSecondary,
                          ),
                        ),
                        Text(
                          vm.emailController.text,
                          style: AppTextStyle.s12_w700(
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation(
                        'enter the code along with your new password.',
                      ),
                      style: AppTextStyle.s12_w400(color: colors.textSecondary),
                    ),
                    SizedBox(height: 30.h(context)),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: MaterialPinField(
                        length: ForgetPasswordViewModel.codeLength,
                        pinController: vm.pinController,
                        theme: MaterialPinTheme(
                          shape: MaterialPinShape.outlined,
                          cellSize: Size(45.w(context), 45.h(context)),
                          spacing: 15.w(context),
                          borderRadius: BorderRadius.circular(10.r(context)),
                          fillColor: colors.surface,
                          borderColor: colors.border,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h(context)),
                    Row(
                      children: [
                        SizedBox(width: 15.w(context)),
                        Obx(
                          () => vm.canResend
                              ? Row(
                                  children: [
                                    Text(
                                      translation("Didn't_receive_the_code?"),
                                      style: AppTextStyle.s10_w400(
                                        color: colors.textPrimary,
                                      ),
                                    ),
                                    AppTextButton(
                                      text: translation('resend_code'),
                                      underline: true,
                                      onPressed: vm.isLoading
                                          ? null
                                          : vm.resendCode,
                                    ),
                                  ],
                                )
                              : Text(
                                  '${translation('resend_after')} ${(vm.secondsLeft.value ~/ 60).toString().padLeft(2, '0')}:${(vm.secondsLeft.value % 60).toString().padLeft(2, '0')}',
                                  style: AppTextStyle.s12_w500(
                                    color: colors.textPrimary,
                                  ),
                                ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h(context)),
                    Divider(color: colors.divider),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: vm.passwordController,
                        hintText: translation('new_password_hint'),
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
                        hintText: translation('confirm_new_password_hint'),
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
                    SizedBox(height: 45.h(context)),
                    Obx(
                      () => vm.isLoading
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: translation('save_passwoerd'),
                              onPressed: vm.resetPassword,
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
