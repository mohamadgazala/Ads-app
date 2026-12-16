import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/dialog_service.dart';
import 'package:Ads_app/core/services/feedback_service.dart';
import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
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

/// تسجيل كل الاعتماديات (Dependency Injection) مرة وحدة قبل runApp.
/// الترتيب: خدمات ثم مستودعات ثم ViewModels، وكل طبقة بتاخد اللي قبلها بالـ constructor.
class StartupBindings {
  StartupBindings._();

  static void init() {
    // ===== خدمات عامة تعيش طول عمر التطبيق (permanent) =====
    Get.put(NavigationService(), permanent: true);
    Get.put(FeedbackService(), permanent: true);
    Get.put(DialogService(), permanent: true);
    Get.put(LanguageService(storage: localStorageService), permanent: true);
    Get.put(ThemeService(storage: localStorageService), permanent: true);
    Get.put(SessionService(storage: localStorageService), permanent: true);
    Get.put(ApiService(), permanent: true);
    Get.put(GoogleAuthService(), permanent: true);
    Get.put(ImagePickerService(), permanent: true);

    // ===== المستودعات (Repositories) =====
    Get.put(AuthRepository(apiService: apiService), permanent: true);
    Get.put(ContentRepository(apiService: apiService), permanent: true);
    Get.put(HomeRepository(apiService: apiService), permanent: true);
    Get.put(LookupsRepository(apiService: apiService), permanent: true);
    Get.put(AdsRepository(apiService: apiService), permanent: true);
    Get.put(UsersRepository(apiService: apiService), permanent: true);

    // ===== ViewModel مشترك طول الجلسة =====
    // permanent لأن حالة الحفظ (isSaved) مشتركة بين البحث والهوم والمحفوظات.
    // بيتفرّغ عند تسجيل الخروج عبر SessionService.
    Get.put(
      SavedViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        adsRepository: adsRepository,
        lookupsRepository: lookupsRepository,
        sessionService: sessionService,
      ),
      permanent: true,
    );

    // ===== ViewModels عمرها عمر الشاشة (fenix = تنبني من جديد عند فتح الشاشة) =====
    Get.lazyPut(
      () => LoginViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        authRepository: authRepository,
        storage: localStorageService,
        googleAuthService: googleAuthService,
        navigationService: navigationService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ForgetPasswordViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        authRepository: authRepository,
        navigationService: navigationService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => CreateAccountViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        authRepository: authRepository,
        storage: localStorageService,
        contentRepository: contentRepository,
        navigationService: navigationService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => HomeViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        homeRepository: homeRepository,
        lookupsRepository: lookupsRepository,
        navigationService: navigationService,
        dialogService: dialogService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => SearchViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        adsRepository: adsRepository,
        lookupsRepository: lookupsRepository,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ProfileViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        usersRepository: usersRepository,
        themeService: themeService,
        navigationService: navigationService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ProfileDetailsViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        usersRepository: usersRepository,
        authRepository: authRepository,
        contentRepository: contentRepository,
        sessionService: sessionService,
        themeService: themeService,
        imagePickerService: imagePickerService,
        navigationService: navigationService,
        dialogService: dialogService,
        profileViewModel: profileViewModel,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => PersonalInformationViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        usersRepository: usersRepository,
        navigationService: navigationService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => NotificationsManagementViewModel(
        feedbackService: feedbackService,
        languageService: languageService,
        usersRepository: usersRepository,
        navigationService: navigationService,
      ),
      fenix: true,
    );
  }
}
