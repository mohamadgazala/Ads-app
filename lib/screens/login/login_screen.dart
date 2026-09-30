// import 'package:flutter/material.dart';
// import 'package:Ads_app/core/di/service_locator.dart';
// import 'package:Ads_app/core/translation/translation_service.dart';
// import 'package:get/get.dart';
// import 'package:Ads_app/core/colors/app_colors.dart';
// import 'package:Ads_app/core/extensions/responsive_extension.dart';
// import 'package:Ads_app/core/Style/app_text_style.dart';
// import 'package:Ads_app/shared/widget/widgets.dart';
// import 'package:Ads_app/screens/create_account/create_account_screen.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = loginController;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Form(
//               key: controller.formKey,
//               child: Column(
//                 children: [
//                   IconButton(
//                     onPressed: () {
//                       showModalBottomSheet(
//                         context: context,
//                         builder: (context) {
//                           return Column(
//                             children: [
//                               AppButton(
//                                 text: translation('arabic_language'),
//                                 onPressed: () {
//                                   controller.changeLanguage('ar');
//                                   Navigator.pop(context);
//                                 },
//                               ),
//                               AppButton(
//                                 text: translation('english_language'),
//                                 onPressed: () {
//                                   controller.changeLanguage('en');
//                                   Navigator.pop(context);
//                                 },
//                               ),
//                             ],
//                           );
//                         },
//                       );
//                     },
//                     icon: Icon(Icons.language),
//                   ),
//                   SizedBox(height: 52.h(context)),
//                   Image.asset(
//                     'assets/images/logo.png',
//                     width: 86.w(context),
//                     height: 86.h(context),
//                   ),
//                   SizedBox(height: 19.h(context)),
//                   Text(
//                     translation('login_title'),
//                     style: AppTextStyle.s16_w700(color: AppColors.black),
//                   ),
//                   SizedBox(height: 5.h(context)),
//                   Text(
//                     translation('login_subtitle'),
//                     style: AppTextStyle.s12_w400(color: AppColors.secondary),
//                   ),
//                   SizedBox(height: 51.h(context)),
//                   AppTextField(
//                     controller: controller.emailController,
//                     hintText: translation('email_hint'),
//                     prefixIconpath: 'assets/images/email.png',
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return translation('email_required');
//                       }
//                       if (!controller.emailReq.hasMatch(value)) {
//                         return translation('email_invalid');
//                       }
//                       return null;
//                     },
//                   ),
//                   SizedBox(height: 30.h(context)),
//                   Obx(
//                     () => AppTextField(
//                       controller: controller.passwordController,
//                       hintText: translation('password_hint'),
//                       prefixIconpath: 'assets/images/lock.png',
//                       obscureText: !controller.showPassword.value,
//                       suffixIcon: InkWell(
//                         onTap: controller.toggleShowPassword,
//                         child: Icon(
//                           controller.showPassword.value
//                               ? Icons.remove_red_eye
//                               : Icons.visibility_off,
//                         ),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return translation('password_required');
//                         } else if (value.length < 6) {
//                           return translation('password_min_length');
//                         }
//                         return null;
//                       },
//                     ),
//                   ),
//                   SizedBox(height: 10.h(context)),
//                   Row(
//                     children: [
//                       Obx(
//                         () => Checkbox(
//                           value: controller.rememberMe.value,
//                           onChanged: controller.toggleRememberMe,
//                         ),
//                       ),
//                       Text(
//                         translation('remember_me'),
//                         style: AppTextStyle.s12_w400(color: AppColors.black),
//                       ),
//                       const Spacer(),
//                       TextButtons(
//                         text: translation('forgot_password'),
//                         isUnderLine: false,
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 30.h(context)),
//                   Obx(
//                     () => controller.isLoading
//                         ? CircularProgressIndicator()
//                         : AppButton(
//                             text: translation('login_button'),
//                             onPressed: controller.login,
//                           ),
//                   ),
//                   SizedBox(height: 40.h(context)),
//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: AppColors.secondary)),
//                       Padding(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 10.w(context),
//                         ),
//                         child: Text(
//                           translation('or_continue_with'),
//                           style: AppTextStyle.s13_w400(color: AppColors.secondary),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: AppColors.secondary)),
//                     ],
//                   ),
//                   SizedBox(height: 40.h(context)),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       SocialButton(
//                         text: translation('apple_button'),
//                         imagepath: 'assets/images/apple.png',
//                       ),
//                       SizedBox(width: 18.w(context)),
//                       SocialButton(
//                         text: translation('google_button'),
//                         imagepath: 'assets/images/google.png',
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 40.h(context)),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         translation('no_account'),
//                         style: AppTextStyle.s10_w400(color: AppColors.black),
//                       ),
//                       SizedBox(width: 5.w(context)),
//                       TextButtons(
//                         text: translation('create_account'),
//                         widget: const CreateAccountScreen(),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widget/app_Text_Field.dart';
import 'package:Ads_app/shared/widget/text_buttons.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: loginController,
      builder: (controller) {
        return SafeArea(
          child: Scaffold(
            body: Padding(
              padding: EdgeInsetsGeometry.all(18.h(context)),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(height: 52.h(context)),
                    Image.asset(
                      'assets/images/logo.png',
                      height: 86.h(context),
                      width: 86.w(context),
                    ),
                    SizedBox(height: 19.h(context)),

                    Text(
                      translation('login_title'),
                      style: AppTextStyle.s16_w700(color: AppColors.text),
                    ),
                    SizedBox(height: 5.h(context)),
                    Text(
                      translation('login_subtitle'),
                      style: AppTextStyle.s12_w400(color: AppColors.grey),
                    ),
                    SizedBox(height: 51.h(context)),
                    AppTextField(
                      hintText: translation('email_hint'),
                      prefixIconpath: 'assets/images/email.png',
                    ),
                    SizedBox(height: 30.h(context)),
                    Obx(
                      () => AppTextField(
                        //controller: controller.passwordController,
                        hintText: translation('password_hint'),
                        prefixIconpath: 'assets/images/lock.png',
                        obscureText: !controller.showPassword.value,
                        suffixIcon: InkWell(
                          onTap: controller.toggleShowPassword,
                          child: Padding(
                            padding: EdgeInsets.only(left: 10.0.w(context)),
                            child: controller.showPassword.value
                                ? Image.asset('assets/images/eye-closed 1.png')
                                : Image.asset(
                                    'assets/images/eye-open 11111.png',
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h(context)),
                    Align(
                      alignment: AlignmentGeometry.bottomLeft,
                      child: AppTextButton(
                        text: translation('forgot_password'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
