import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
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
                      'إنشاء حساب',
                      style: TextStyle(
                        fontSize: 16.sp(context),
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      'ادخل المعلومات المطلوبة أدناه',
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
                      hintText: 'الاسم الكامل',
                      prefixIconpath: 'assets/images/user.png',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'الاسم الكامل مطلوب';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30.h(context)),
                    AppTextField(
                      controller: controller.emailController,
                      hintText: 'البريد الالكتروني',
                      prefixIconpath: 'assets/images/email.png',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'البريد الإلكتروني مطلوب';
                        }
                        if (!controller.emailReq.hasMatch(value)) {
                          return 'البريد الإلكتروني غير صحيح';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: controller.passwordController,
                        hintText: 'كلمة المرور',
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
                            return 'كلمة المرور مطلوبة';
                          }
                          if (!controller.passwordReq.hasMatch(value)) {
                            return 'كلمة المرور يجب أن تحتوي على 8 أحرف على الأقل، حرف كبير، حرف صغير، رقم، ورمز خاص';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        controller: controller.confirmPasswordController,
                        hintText: 'تأكيد كلمة المرور',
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
                            return 'تأكيد كلمة المرور مطلوب';
                          }
                          if (value != controller.passwordController.text) {
                            return 'كلمتا المرور غير متطابقتين';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : AppButton(
                              text: 'انشاء الحساب',
                              onPressed: controller.createAccount,
                            ),
                    ),
                    SizedBox(height: 60.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'بالمتابعة, أنت توافق على ',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                            color: AppColors.secondary,
                          ),
                        ),
                        TextButtons(text: 'الشروط والاحكام'),
                        Text(
                          ' و ',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                            color: AppColors.secondary,
                          ),
                        ),
                        TextButtons(text: 'سياسة الخصوصية'),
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
