import 'package:Ads_app/core/services/notification_service.dart';
import 'package:Ads_app/data/repository/home_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:Ads_app/data/repository/notification_repository.dart';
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
import 'package:get/get.dart';

class StartupBindings extends Bindings {
  @override
  void dependencies() {

    Get.put(ApiService(), permanent: true);
    Get.put(AuthRepository(apiService: apiService), permanent: true);
    Get.put(ContentRepository(apiService: apiService), permanent: true);
    Get.put(HomeRepository(apiService: apiService), permanent: true);
    Get.put(LookupsRepository(apiService: apiService), permanent: true);
    Get.put(NotificationRepository(apiService: apiService), permanent: true);

    Get.put(
      NotificationService(
        notificationRepository: notificationRepository,
        storage: localStorageService,
      ),
      permanent: true,
    );

    Get.put(GoogleAuthService(), permanent: true);

 

    Get.lazyPut(
      () => LoginController(
        authRepository: authRepository,
        storage: localStorageService,
        googleAuthService: googleAuthService,
        languageService:
            languageService, 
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
            contentRepository, 
      ),

      fenix: true,
    );
    Get.lazyPut(
      () => HomeController(
        homeRepository: homeRepository,
        lookupsRepository: lookupsRepository,
      ),
      fenix: true,
    );
    Get.put(LanguageService(), permanent: true);
  }
}
