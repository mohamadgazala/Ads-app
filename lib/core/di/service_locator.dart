import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/data/repository/home_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:Ads_app/features/auth/create_account/create_account_controller.dart';
import 'package:Ads_app/features/auth/login/login_controller.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/data/repository/content_repository.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_controller.dart';
import 'package:Ads_app/features/home/home_controller.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_controller.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_controller.dart';
import 'package:Ads_app/features/profile/profile_controller.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_controller.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

ApiService get apiService => Get.find<ApiService>();
LocalStorageService get localStorageService => Get.find<LocalStorageService>();
AuthRepository get authRepository => Get.find<AuthRepository>();
LoginController get loginController => Get.find<LoginController>();
ForgetPasswordController get forgetPasswordController =>
    Get.find<ForgetPasswordController>();
CreateAccountController get createAccountController =>
    Get.find<CreateAccountController>();
SharedPreferences get sharedPreferences => Get.find<SharedPreferences>();
LanguageService get languageService => Get.find<LanguageService>();
ContentRepository get contentRepository => Get.find<ContentRepository>();
GoogleAuthService get googleAuthService => Get.find<GoogleAuthService>();
HomeRepository get homeRepository => Get.find<HomeRepository>();
LookupsRepository get lookupsRepository => Get.find<LookupsRepository>();
HomeController get homeController => Get.find<HomeController>();
// (جديد) getters ميزة البروفايل والخدمات الجديدة
UsersRepository get usersRepository => Get.find<UsersRepository>();
ImagePickerService get imagePickerService => Get.find<ImagePickerService>();
ThemeService get themeService => Get.find<ThemeService>();
ProfileController get profileController => Get.find<ProfileController>();
ProfileDetailsController get profileDetailsController =>
    Get.find<ProfileDetailsController>();
PersonalInformationController get personalInformationController =>
    Get.find<PersonalInformationController>();
NotificationsManagementController get notificationsManagementController =>
    Get.find<NotificationsManagementController>();