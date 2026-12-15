import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

// نافذة اختيار مصدر الصورة (الكاميرا أو المعرض) مطابقة لتصميم Change Profile Picture
void showChangeAvatarBottomSheet(
  BuildContext context,
  ProfileDetailsController controller,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1C2233) : AppColors.white;
  final textColor = isDark ? AppColors.white : AppColors.black;

  showModalBottomSheet(
    context: context,
    backgroundColor: bgColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(20.r(context)),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w(context),
          vertical: 20.h(context),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translation('change_profile_picture'),
              style: AppTextStyle.s16_w700(color: textColor),
            ),
            SizedBox(height: 16.h(context)),
            InkWell(
              onTap: () {
                Navigator.of(sheetContext).pop();
                controller.pickAndUploadAvatar(ImageSource.camera);
              },
              borderRadius: BorderRadius.circular(10.r(context)),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h(context)),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/profile/camera 1.svg',
                      width: 22.r(context),
                      height: 22.r(context),
                      colorFilter: ColorFilter.mode(
                        isDark ? AppColors.white : Colors.grey.shade700,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 12.w(context)),
                    Text(
                      translation('take_photo_camera'),
                      style: AppTextStyle.s14_w500(color: textColor),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              color: isDark ? Colors.white12 : Colors.grey.shade200,
              height: 1,
            ),
            InkWell(
              onTap: () {
                Navigator.of(sheetContext).pop();
                controller.pickAndUploadAvatar(ImageSource.gallery);
              },
              borderRadius: BorderRadius.circular(10.r(context)),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h(context)),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/profile/gallery-wide 1.svg',
                      width: 22.r(context),
                      height: 22.r(context),
                      colorFilter: ColorFilter.mode(
                        isDark ? AppColors.white : Colors.grey.shade700,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 12.w(context)),
                    Text(
                      translation('choose_photo_gallery'),
                      style: AppTextStyle.s14_w500(color: textColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// نافذة تأكيد تسجيل الخروج مطابقة لتصميم Logout.jpg
void showLogoutConfirmationDialog(
  BuildContext context,
  ProfileDetailsController controller,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1C2233) : AppColors.white;
  final textColor = isDark ? AppColors.white : AppColors.black;

  showDialog(
    context: context,
    builder: (dialogContext) => Dialog(
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r(context)),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r(context)),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56.r(context),
                height: 56.r(context),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/profile/logout-3 1.png',
                    width: 26.r(context),
                    height: 26.r(context),
                  ),
                ),
              ),
              SizedBox(height: 16.h(context)),
              Text(
                translation('confirm_logout_title'),
                textAlign: TextAlign.center,
                style: AppTextStyle.s16_w700(color: textColor),
              ),
              SizedBox(height: 10.h(context)),
              Text(
                translation('confirm_logout_body'),
                textAlign: TextAlign.center,
                maxLines: 6,
                style: AppTextStyle.s12_w400(color: Colors.grey),
              ),
              SizedBox(height: 22.h(context)),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44.h(context),
                      child: ElevatedButton(
                        onPressed: controller.isLoggingOut
                            ? null
                            : () async {
                                await controller.logout();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r(context)),
                          ),
                        ),
                        child: controller.isLoggingOut
                            ? SizedBox(
                                width: 18.r(context),
                                height: 18.r(context),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.white,
                                ),
                              )
                            : Text(
                                translation('logout_button'),
                                style: AppTextStyle.s14_w500(
                                  color: AppColors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w(context)),
                  Expanded(
                    child: SizedBox(
                      height: 44.h(context),
                      child: OutlinedButton(
                        onPressed: controller.isLoggingOut
                            ? null
                            : () => Navigator.of(dialogContext).pop(),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: isDark
                                ? Colors.white24
                                : Colors.grey.shade400,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r(context)),
                          ),
                        ),
                        child: Text(
                          translation('general_cancel'),
                          style: AppTextStyle.s14_w500(color: textColor),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// نافذة تأكيد حذف الحساب مطابقة لتصميم Delete Account.jpg
void showDeleteAccountConfirmationDialog(
  BuildContext context,
  ProfileDetailsController controller,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1C2233) : AppColors.white;
  final textColor = isDark ? AppColors.white : AppColors.black;

  showDialog(
    context: context,
    builder: (dialogContext) => Dialog(
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r(context)),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r(context)),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56.r(context),
                height: 56.r(context),
                decoration: BoxDecoration(
                  color: AppColors.red.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    'assets/images/profile/delete-2 1.png',
                    width: 26.r(context),
                    height: 26.r(context),
                  ),
                ),
              ),
              SizedBox(height: 16.h(context)),
              Text(
                translation('confirm_delete_account_title'),
                textAlign: TextAlign.center,
                style: AppTextStyle.s16_w700(color: textColor),
              ),
              SizedBox(height: 10.h(context)),
              Text(
                translation('confirm_delete_account_body'),
                textAlign: TextAlign.center,
                maxLines: 6,
                style: AppTextStyle.s12_w400(color: Colors.grey),
              ),
              SizedBox(height: 22.h(context)),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44.h(context),
                      child: ElevatedButton(
                        onPressed: controller.isDeletingAccount
                            ? null
                            : () async {
                                await controller.deleteAccount();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r(context)),
                          ),
                        ),
                        child: controller.isDeletingAccount
                            ? SizedBox(
                                width: 18.r(context),
                                height: 18.r(context),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.white,
                                ),
                              )
                            : Text(
                                translation('delete_account'),
                                style: AppTextStyle.s14_w500(
                                  color: AppColors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w(context)),
                  Expanded(
                    child: SizedBox(
                      height: 44.h(context),
                      child: OutlinedButton(
                        onPressed: controller.isDeletingAccount
                            ? null
                            : () => Navigator.of(dialogContext).pop(),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: isDark
                                ? Colors.white24
                                : Colors.grey.shade400,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r(context)),
                          ),
                        ),
                        child: Text(
                          translation('general_cancel'),
                          style: AppTextStyle.s14_w500(color: textColor),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// نافذة اختيار اللغة وحفظها محلياً وعلى السيرفر
void showLanguageBottomSheet(
  BuildContext context,
  ProfileDetailsController controller,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1C2233) : AppColors.white;
  final textColor = isDark ? AppColors.white : AppColors.black;

  final languages = [
    {'code': 'ar', 'label': translation('arabic_language')},
    {'code': 'en', 'label': translation('english_language')},
    {'code': 'tr', 'label': translation('turkish_language')},
  ];

  showModalBottomSheet(
    context: context,
    backgroundColor: bgColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(20.r(context)),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w(context),
          vertical: 20.h(context),
        ),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                translation('choose_language'),
                style: AppTextStyle.s16_w700(color: textColor),
              ),
              SizedBox(height: 12.h(context)),
              ...languages.map((lang) {
                final isSelected =
                    controller.currentLocale.value == lang['code'];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    lang['label']!,
                    style: AppTextStyle.s14_w500(color: textColor),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    controller.changeLanguage(lang['code']!);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    ),
  );
}
