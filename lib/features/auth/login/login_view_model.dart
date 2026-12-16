import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/request_status.dart';
import 'package:Ads_app/core/services/google_sign_in_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/login_request_model.dart';
import 'package:Ads_app/data/models/apis/social_request_model.dart';
import 'package:Ads_app/data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginViewModel extends BaseViewModel {
  LoginViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.storage,
    required this.authRepository,
    required this.googleAuthService,
    required this.navigationService,
  });

  final LocalStorageService storage;
  final AuthRepository authRepository;
  final GoogleAuthService googleAuthService;
  final NavigationService navigationService;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  // موحد بكل شاشات المصادقة: false = مخفية، true = ظاهرة
  final RxBool isPasswordVisible = false.obs;
  final RxBool rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController(text: storage.getEmail());
    passwordController = TextEditingController();
    rememberMe.value = storage.getRememberMe();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleRememberMe(bool? value) {
    if (value != null) rememberMe.value = value;
  }

  void goToForgetPassword() => navigationService.pushForgetPassword();

  void goToCreateAccount() => navigationService.pushCreateAccount();

  Future<void> changeLanguage(String culture) =>
      languageService.changeLanguage(culture);

  Future<void> loginWithGoogle() async {
    setRxRequestStatus(RequestStatus.loading);
    try {
      final idToken = await googleAuthService.signInAndGetIdToken();
      if (idToken == null) {
        showErrorMessage(translation('google_sign_in_cancelled'));
        return;
      }
      await _loginWithSocial(idToken);
    } finally {
      setRxRequestStatus(RequestStatus.success);
    }
  }

  Future<void> login() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      showErrorMessage(translation('please_verify_data'));
      return;
    }

    setRxRequestStatus(RequestStatus.loading);
    final result = await authRepository.login(
      loginRequest: LoginRequestModel(
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
    );
    setRxRequestStatus(RequestStatus.success);

    await result.fold<Future<void>>(
      (errors) async => showError(errors),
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
        navigationService.goToMain();
      },
    );
  }

  Future<void> _loginWithSocial(String idToken) async {
    final result = await authRepository.social(
      request: SocialRequestModel(provider: 'google', idToken: idToken),
    );

    await result.fold<Future<void>>(
      (errors) async => showError(errors),
      (data) async {
        await storage.setAccessToken(value: data.accessToken ?? '');
        await storage.setRefreshToken(value: data.refreshToken ?? '');
        await storage.setLoggedIn(value: true);
        navigationService.goToMain();
      },
    );
  }
}
