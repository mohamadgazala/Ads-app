import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/view/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/shared/widget/widgets.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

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
                key: controller.forgetformKey,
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
                    Text(
                      translation(
                        'Enter_your_email_address_and we_will_send_you_a_6-digit_verification_code',
                      ),
                      style: AppTextStyle.s12_w400(color: AppColors.black),
                    ),
                    SizedBox(height: 50.h(context)),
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
                    SizedBox(height: 255.h(context)),
                    Obx(
                      () => controller.isLoading
                          ? CircularProgressIndicator()
                          : AppButton(
                              text: translation('send_code'),
                              onPressed: controller.forgetpassword,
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
