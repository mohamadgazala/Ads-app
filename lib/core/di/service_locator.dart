import 'package:Ads_app/data/repository/adsrepository.dart';
import 'package:Ads_app/data/repository/home_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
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
import 'package:Ads_app/features/search/search_controller.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
// (جديد) متطلبات إضافة الإعلان.
import 'package:Ads_app/core/services/ad_upload_service.dart';
import 'package:Ads_app/core/services/location_service.dart';
import 'package:Ads_app/data/repository/add_ad_repository.dart';
import 'package:Ads_app/features/add_ad/add_ad_controller.dart';
import 'package:image_picker/image_picker.dart';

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
AdsRepository get adsRepository => Get.find<AdsRepository>();
SearchController get searchController => Get.find<SearchController>();

// (جديد)
AdUploadService get adUploadService => Get.find<AdUploadService>();
AddAdRepository get addAdRepository => Get.find<AddAdRepository>();
AddAdController get addAdController => Get.find<AddAdController>();
ImagePicker get adImagePicker => Get.find<ImagePicker>();
LocationService get adLocationService => Get.find<LocationService>();
