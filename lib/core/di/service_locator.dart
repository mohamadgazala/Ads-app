import 'package:Ads_app/screens/create_account/create_account_controller.dart';
import 'package:Ads_app/screens/login/login_controller.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/repository/login_repository.dart';
import 'package:Ads_app/data/repository/register_repository.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

ApiService get apiService => Get.find<ApiService>();
LocalStorageService get localStorageService => Get.find<LocalStorageService>();
LoginRepository get loginRepository => Get.find<LoginRepository>();
RegisterRepository get registerRepository => Get.find<RegisterRepository>();
LoginController get loginController => Get.find<LoginController>();
CreateAccountController get createAccountController =>
    Get.find<CreateAccountController>();
SharedPreferences get sharedPreferences => Get.find<SharedPreferences>();
LanguageService get languageService => Get.find<LanguageService>();