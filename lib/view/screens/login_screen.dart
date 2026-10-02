import 'package:Ads_app/view/screens/forget%20password/forget_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/shared/widget/widgets.dart';
import 'create_account_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = loginController;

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
                    // IconButton(
                    //   onPressed: () {
                    //     showModalBottomSheet(
                    //       context: context,
                    //       builder: (context) {
                    //         return Column(
                    //           children: [
                    //             AppButton(
                    //               text: translation('arabic_language'),
                    //               onPressed: () {
                    //                 controller.changeLanguage('ar');
                    //                 Navigator.pop(context);
                    //               },
                    //             ),
                    //             AppButton(
                    //               text: translation('english_language'),
                    //               onPressed: () {
                    //                 controller.changeLanguage('en');
                    //                 Navigator.pop(context);
                    //               },
                    //             ),
                    //           ],
                    //         );
                    //       },
                    //     );
                    //   },
                    //   icon: Icon(Icons.language),
                    // ),
                    SizedBox(height: 52.h(context)),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 86.w(context),
                      height: 86.h(context),
                    ),
                    SizedBox(height: 19.h(context)),
                    Text(
                      translation('login_title'),
                      style: TextStyle(
                        fontSize: 16.sp(context),
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation('login_subtitle'),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp(context),
                        color: AppColors.black,
                      ),
                    ),
                    SizedBox(height: 51.h(context)),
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
                        obscureText: controller.showPassword.value,
                        suffixIcon: InkWell(
                          onTap: controller.toggleShowPassword,
                          child: Icon(
                            controller.showPassword.value
                                ? Icons.visibility_off
                                : Icons.remove_red_eye,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return translation('password_required');
                          } else if (value.length < 6) {
                            return translation('password_min_length');
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 10.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Obx(
                        //   () => Checkbox(
                        //     value: controller.rememberMe.value,
                        //     onChanged: controller.toggleRememberMe,
                        //   ),
                        // ),
                        // Text(
                        //   translation('remember_me'),
                        //   style: TextStyle(
                        //     fontFamily: 'Cairo',
                        //     fontSize: 12.sp(context),
                        //   ),
                        // ),
                        // const Spacer(),
                        AppTextButton(
                          text: translation('forgot_password'),
                          onPressed: controller.gotoforgetpasswordscreen,
                          underline: false,
                        ),
                        SizedBox(width: 14.w(context)),
                      ],
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => controller.isLoading
                          ? CircularProgressIndicator()
                          : AppButton(
                              text: translation('login_button'),
                              onPressed: controller.login,
                            ),
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      children: [
                        Expanded(child: Divider(color: AppColors.secondary)),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w(context),
                          ),
                          child: Text(
                            translation('or_continue_with'),
                            style: TextStyle(
                              fontSize: 13.sp(context),
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: AppColors.secondary)),
                      ],
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SocialButton(
                          text: translation('apple_button'),
                          imagepath: 'assets/images/apple.png',
                        ),
                        SizedBox(width: 18.w(context)),
                        SocialButton(
                          text: translation('google_button'),
                          imagepath: 'assets/images/google.png',
                          onTap: controller.loginWithGoogle,
                        ),
                      ],
                    ),
                    SizedBox(height: 40.h(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          translation('no_account'),
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 10.sp(context),
                          ),
                        ),
                        AppTextButton(
                          text: translation('create_account'),
                          onPressed: controller.gotocreateaccountscreen,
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
