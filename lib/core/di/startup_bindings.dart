import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/data/repository/home_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:Ads_app/features/auth/create_account/create_account_controller.dart';
import 'package:Ads_app/features/auth/login/login_controller.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/data/repository/content_repository.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_controller.dart';
import 'package:Ads_app/features/home/home_controller.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_controller.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_controller.dart';
import 'package:Ads_app/features/profile/profile_controller.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_controller.dart';
import 'package:get/get.dart';

class StartupBindings extends Bindings {
  // (قديم) كان ينفذ dependencies() من الـ constructor، ومرة ثانية من GetMaterialApp(initialBinding)
  // فكان التسجيل بيصير مرتين. هلق الاستدعاء بيصير مرة وحدة من main().
  // StartupBindings() {
  //   dependencies();
  // }

  @override
  void dependencies() {
    // ===== خدمات ومستودعات: تعيش طول عمر التطبيق (permanent) =====
    // (قديم) Get.lazyPut(() => ApiService());
    // ليش علقته: كان بدون fenix وبدون permanent، فلما الشاشة الي أنشأته (مثلاً Login) بتنحذف
    // GetX بيحذفه نهائياً، وأول ما يرجع أي ريبوزيتوري يطلبه بيطلع "ApiService not found".
    Get.put(ApiService(), permanent: true);

    // (قديم) Get.putAsync(() async => LocalStorageService(sharedPreferences: sharedPreferences));
    // ليش علقته: LocalStorageService مسجل أصلاً بالـ main (كان عم ينسجل مرتين).

    // (قديم) Get.lazyPut(() => AuthRepository(apiService: apiService), fenix: true);
    // (قديم) Get.lazyPut(() => ContentRepository(apiService: apiService), fenix: true);
    // ليش علقتهم: الريبوزيتوري مالو حالة، فمنسجله مرة وحدة permanent بدل ما ينحذف وينبني من جديد.
    Get.put(AuthRepository(apiService: apiService), permanent: true);
    Get.put(ContentRepository(apiService: apiService), permanent: true);
    Get.put(HomeRepository(apiService: apiService), permanent: true);
    Get.put(LookupsRepository(apiService: apiService), permanent: true);
    // (جديد) مستودع وخدمات ميزة البروفايل (الثيم واختيار الصور)
    Get.put(UsersRepository(apiService: apiService), permanent: true);
    Get.put(ImagePickerService(), permanent: true);
    Get.put(ThemeService(storage: localStorageService), permanent: true);

    // (جديد) GoogleAuthService كان ينبني مباشرة جوا LoginController (GoogleAuthService()) خارج الـ DI.
    // permanent وليس fenix: لأن عنده حالة (_initialized) والـ GoogleSignIn.instance.initialize()
    // المفروض ينادى مرة وحدة؛ لو انحذف وانبنى من جديد (fenix) رح ينادي initialize مرة ثانية.
    Get.put(GoogleAuthService(), permanent: true);

    // (قديم) Get.put(LanguageService());
    // ليش علقته: خدمة عامة لازم تكون permanent.
    Get.put(LanguageService(), permanent: true);

    // ===== كونترولرات: عمرها عمر الشاشة (fenix = تنبني من جديد كل مرة بنفتح الشاشة) =====

    Get.lazyPut(
      () => LoginController(
        authRepository: authRepository,
        storage: localStorageService,
        googleAuthService: googleAuthService, // (جديد)
        languageService:
            languageService, // (جديد) كان يُقرأ كـ global جوا الكونترولر
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ForgetPasswordController(authRepository: authRepository),
      fenix: true,
    );
    Get.lazyPut(
      () => CreateAccountController(
        authRepository: authRepository,
        storage: localStorageService,
        contentRepository:
            contentRepository, // (جديد) كان يُقرأ كـ global جوا الكونترولر
      ),

      // (جديد) fenix: true — كان ناقص، وبدونه لما الشاشة بتنحذف الكونترولر بيختفي نهائياً
      // ولما ترجع تفتح الشاشة بيطلع خطأ "CreateAccountController not found".
      fenix: true,
    );
    Get.lazyPut(
      () => HomeController(
        homeRepository: homeRepository,
        lookupsRepository: lookupsRepository,
      ),
      fenix: true,
    );
    // (جديد) كونترولرات ميزة البروفايل الكاملة
    Get.lazyPut(
      () => ProfileController(
        usersRepository: usersRepository,
        themeService: themeService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ProfileDetailsController(
        usersRepository: usersRepository,
        authRepository: authRepository,
        contentRepository: contentRepository,
        storage: localStorageService,
        languageService: languageService,
        themeService: themeService,
        imagePickerService: imagePickerService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => PersonalInformationController(
        usersRepository: usersRepository,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => NotificationsManagementController(
        usersRepository: usersRepository,
      ),
      fenix: true,
    );
  }
}
