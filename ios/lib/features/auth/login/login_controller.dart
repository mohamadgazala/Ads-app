import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/data/model/apis/SocialRequestModel.dart';
import 'package:Ads_app/features/auth/create_account/create_account_screen.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:Ads_app/data/model/apis/language_model.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/model/apis/login_request_model.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/features/main/main_screen.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class LoginController extends BaseController {
  LoginController({
    required this.storage,
    required this.authRepository,
    required this.googleAuthService,
    required this.languageService,
  });
  final LocalStorageService storage;
  final AuthRepository authRepository;
  final GoogleAuthService googleAuthService;
  final LanguageService languageService;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  RxBool showPassword = true.obs;
  RxBool rememberMe = false.obs;

  final RegExp emailReq = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();

    emailController.text = storage.getEmail();
    rememberMe.value = storage.getRememberMe();
  }


  Future<void> loginWithGoogle() async {
    setRxRequestStatus(RequestStatus.loading);
    try {
      final idToken = await googleAuthService.signInAndGetIdToken();

      if (idToken == null) {
        Get.snackbar(
          translation('error_title'),
          translation('google_sign_in_cancelled'),
        );
        return;
      }

      print('Google ID Token: $idToken');
      await loginWithSocial(idToken);
    } finally {
      setRxRequestStatus(RequestStatus.sucsess);
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void toggleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void toggleRememberMe(bool? value) {
    if (value != null) {
      rememberMe.value = value;
    }
  }

  void goToForgetPasswordScreen() {
    Get.to(ForgetPasswordScreen());
  }

  void goToCreateAccountScreen() {
    Get.to(CreateAccountScreen());
  }

  void changeLanguage(String culture) async {
    Get.updateLocale(Locale(culture));

    storage.saveAppLanguage(
      langModel: LanguageModel(id: "", culture: culture, isActive: true),
    );

    languageService.refreshAppLanguage();
  }

  Future<void> loginWithSocial(String idToken) async {
    final result = await authRepository.social(
      socialRequestModel: SocialRequestModel(
        provider: "google",
        idToken: idToken,
      ),
    );

    await result.fold<Future<void>>(
      (errors) async {
        final message = errors.isNotEmpty
            ? errors.first.message ?? translation('something_went_wrong')
            : translation('something_went_wrong');
        Get.snackbar(translation('error_title'), message);
      },
      (data) async {
        await storage.setAccessToken(value: data.accessToken ?? '');
        await storage.setRefreshToken(value: data.refreshToken ?? '');
        await storage.setLoggedIn(value: true);
        Get.offAll(() => MainScreen());
      },
    );
  }

  Future<void> login() async {
    final isValid = formKey.currentState?.validate() ?? false;

    if (!isValid) {
      Get.snackbar(
        translation('error_title'),
        translation('please_verify_data'),
      );
      return;
    }

    setRxRequestStatus(RequestStatus.loading);

    final result = await authRepository.login(
      loginRequest: LoginRequestModel(
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
    );

    setRxRequestStatus(RequestStatus.sucsess);

    result.fold(
      (errors) {
        final message = errors.isNotEmpty
            ? errors.first.message ?? translation('something_went_wrong')
            : translation('something_went_wrong');
        Get.snackbar(translation('error_title'), message);
      },
      (loginData) async {
        await storage.setAccessToken(value: loginData.accessToken ?? '');
        await storage.setRefreshToken(value: loginData.refreshToken ?? '');

        if (rememberMe.value) {
          await storage.setEmail(value: emailController.text.trim());
        } else {
          await storage.removeEmail();
        }

        await storage.setRememberMe(value: rememberMe.value);
        await storage.setLoggedIn(value: true);

        Get.off(() => MainScreen());
      },
    );
  }
}
