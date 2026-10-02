import 'package:Ads_app/controllers/create_account_controller.dart';
import 'package:Ads_app/controllers/login_controller.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/data/repository/content_repository.dart';
import 'package:Ads_app/data/repository/login_repository.dart';
import 'package:Ads_app/data/repository/register_repository.dart';
import 'package:Ads_app/view/screens/forget%20password/forget_password_controller.dart';
import 'package:get/get.dart';

class StartupBindings extends Bindings {
  StartupBindings() {
    dependencies();
  }

  @override
  void dependencies() {
    Get.lazyPut(() => ApiService());
    Get.putAsync(
      () async => LocalStorageService(sharedPreferences: sharedPreferences),
    );

    Get.lazyPut(() => LoginRepository(apiService: apiService));
    Get.lazyPut(() => RegisterRepository(apiService: apiService));
    Get.lazyPut(() => AuthRepository(apiService: apiService), fenix: true);
    Get.lazyPut(() => ContentRepository(apiService: apiService), fenix: true);


    Get.lazyPut(
      () => LoginController(
        loginRepository: loginRepository,
        storage: localStorageService,
      ),
      fenix: true,
    );
    Get.lazyPut(
      () => ForgetPasswordController(authRepository: authRepository),
      fenix: true,
    );
    Get.lazyPut(
      () => CreateAccountController(
        registerRepository: registerRepository,
        storage: localStorageService,
      ),
    );
    Get.put(LanguageService());
  }
}
