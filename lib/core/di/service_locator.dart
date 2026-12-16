import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/dialog_service.dart';
import 'package:Ads_app/core/services/feedback_service.dart';
import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/services/session_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/data/repositories/ads_repository.dart';
import 'package:Ads_app/data/repositories/auth_repository.dart';
import 'package:Ads_app/data/repositories/content_repository.dart';
import 'package:Ads_app/data/repositories/home_repository.dart';
import 'package:Ads_app/data/repositories/lookups_repository.dart';
import 'package:Ads_app/data/repositories/users_repository.dart';
import 'package:Ads_app/features/auth/create_account/create_account_view_model.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_view_model.dart';
import 'package:Ads_app/features/auth/login/login_view_model.dart';
import 'package:Ads_app/features/home/home_view_model.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_view_model.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_view_model.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_view_model.dart';
import 'package:Ads_app/features/profile/profile_view_model.dart';
import 'package:Ads_app/features/saved/saved_view_model.dart';
import 'package:Ads_app/features/search/search_view_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ---- Services ----
SharedPreferences get sharedPreferences => Get.find<SharedPreferences>();
LocalStorageService get localStorageService => Get.find<LocalStorageService>();
ApiService get apiService => Get.find<ApiService>();
NavigationService get navigationService => Get.find<NavigationService>();
FeedbackService get feedbackService => Get.find<FeedbackService>();
DialogService get dialogService => Get.find<DialogService>();
LanguageService get languageService => Get.find<LanguageService>();
ThemeService get themeService => Get.find<ThemeService>();
SessionService get sessionService => Get.find<SessionService>();
GoogleAuthService get googleAuthService => Get.find<GoogleAuthService>();
ImagePickerService get imagePickerService => Get.find<ImagePickerService>();

// ---- Repositories ----
AuthRepository get authRepository => Get.find<AuthRepository>();
ContentRepository get contentRepository => Get.find<ContentRepository>();
HomeRepository get homeRepository => Get.find<HomeRepository>();
LookupsRepository get lookupsRepository => Get.find<LookupsRepository>();
AdsRepository get adsRepository => Get.find<AdsRepository>();
UsersRepository get usersRepository => Get.find<UsersRepository>();

// ---- ViewModels ----
LoginViewModel get loginViewModel => Get.find<LoginViewModel>();
ForgetPasswordViewModel get forgetPasswordViewModel =>
    Get.find<ForgetPasswordViewModel>();
CreateAccountViewModel get createAccountViewModel =>
    Get.find<CreateAccountViewModel>();
HomeViewModel get homeViewModel => Get.find<HomeViewModel>();
SearchViewModel get searchViewModel => Get.find<SearchViewModel>();
SavedViewModel get savedViewModel => Get.find<SavedViewModel>();
ProfileViewModel get profileViewModel => Get.find<ProfileViewModel>();
ProfileDetailsViewModel get profileDetailsViewModel =>
    Get.find<ProfileDetailsViewModel>();
PersonalInformationViewModel get personalInformationViewModel =>
    Get.find<PersonalInformationViewModel>();
NotificationsManagementViewModel get notificationsManagementViewModel =>
    Get.find<NotificationsManagementViewModel>();
