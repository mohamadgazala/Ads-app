import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_widget/settings_arrow_widget.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_widget/settings_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:get/get.dart';

class ProfileDetailsScreen extends StatelessWidget {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: loginController,
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  
                  SizedBox(height: 40.h(context)),
                  SettingsCard(
                    x: true,
                    icon: 'assets/images/profile/sha5s.png',
                    title: 'المعلومات الشخصية',
                    children: [
                      Text(
                        'البريد الالكتروني',
                        style: AppTextStyle.s10_w400(color: AppColors.black),
                      ),
                      SizedBox(height: 10.h(context)),
                      Text(
                        'ads@gmail.com',
                        style: AppTextStyle.s16_w400(color: AppColors.black),
                      ),
                      SizedBox(height: 10.h(context)),

                      Text(
                        'رقم الهاتف',
                        style: AppTextStyle.s10_w400(color: AppColors.black),
                      ),
                      SizedBox(height: 10.h(context)),

                      Text(
                        '094242424424244',
                        style: AppTextStyle.s16_w400(color: AppColors.black),
                      ),
                    ],
                  ),

                  SizedBox(height: 30.h(context)),
                  SettingsCard(
                    icon: 'assets/images/profile/Background.png',
                    title: 'التفضيلات',
                    children: [
                      Text(
                        'الاشعارات',
                        style: AppTextStyle.s10_w400(color: AppColors.black),
                      ),
                      SizedBox(height: 10.h(context)),
                      SettingsArrow(
                        title: 'تخصيص الاشعرات',
                        onTap: () {},
                        icon: 'assets/images/profile/notification 1.png',
                      ),
                      SizedBox(height: 7.h(context)),
                      Text(
                        'المظهر',
                        style: AppTextStyle.s10_w400(color: AppColors.black),
                      ),
                      SizedBox(height: 7.h(context)),

                      InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/images/profile/language 1.png',
                              ),
                              SizedBox(width: 10.h(context)),
                              Text(
                                'اللغة',
                                style: AppTextStyle.s14_w500(
                                  color: AppColors.black,
                                ),
                              ),
                              Spacer(),
                              Text('العربية'),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          child: Row(
                            children: [
                              Image.asset('assets/images/profile/moon 1.png'),
                              SizedBox(width: 10.h(context)),
                              Text(
                                'الوضع الداكن',
                                style: AppTextStyle.s14_w500(
                                  color: AppColors.black,
                                ),
                              ),
                              Spacer(),
                              Switch(
                                value: true,
                                onChanged: (x) => {false},
                                activeColor: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h(context)),

                  SettingsCard(
                    icon: 'assets/images/profile/der3.png',
                    title: 'الحماية والخصوصية',
                    children: [
                      SettingsArrow(
                        title: 'سياسة الاستخدام',
                        onTap: () {},
                        icon: 'assets/images/profile/security-safe 1.png',
                      ),
                      SettingsArrow(
                        title: 'الشروط والاحكام',
                        onTap: () {},
                        icon: "assets/images/profile/security-user 1.png",
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h(context)),
                  SettingsCard(
                    icon: 'assets/images/profile/siting.png',
                    title: 'اعدادات الحساب',
                    children: [
                      SettingsArrow(
                        title: 'تسجيل الخروج',
                        onTap: () {},
                        icon: 'assets/images/profile/logout-3 1.png',
                      ),
                      SettingsArrow(
                        title: 'حذف الحساب',
                        onTap: () {},
                        icon: 'assets/images/profile/delete-2 1.png',
                        color: AppColors.red,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
