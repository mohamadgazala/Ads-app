import 'package:Ads_app/shared/widget/webviewwidget.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/model/apis/register_request_model.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/data/repository/content_repository.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class CreateAccountController extends BaseController {
  CreateAccountController({
    required this.storage,
    required this.authRepository,
    required this.contentRepository,
  });

  final LocalStorageService storage;
  final AuthRepository authRepository;
  final ContentRepository contentRepository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController fullNameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  RxBool showPassword = false.obs;
  RxBool showConfirmPassword = false.obs;

  final RegExp emailReq = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  final RegExp passwordReq = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  @override
  void onInit() {
    super.onInit();
    fullNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    getLinks();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void toggleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void toggleShowConfirmPassword() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  String termsUrl = '';
  String privacyUrl = '';

  Future<void> getLinks() async {
    final result = await contentRepository.links();
    result.fold((l) {}, (r) {
      termsUrl = r.termsUrl ?? '';
      privacyUrl = r.privacyUrl ?? '';
    });
  }

  void openTermsUrl() {
    _openWebPage(termsUrl, translation('terms_and_conditions'));
  }

  void openPrivacyUrl() {
    _openWebPage(privacyUrl, translation('privacy_policy'));
  }

  void _openWebPage(String url, String title) {
    if (url.isEmpty) {
      Get.snackbar(
        translation('error_title'),
        translation('something_went_wrong'),
      );
      return;
    }
    Get.to(() => WebViewScreen(url: url, title: title));
  }

  Future<void> createAccount() async {
    final isValid = formKey.currentState?.validate() ?? false;

    if (!isValid) {
      Get.snackbar(
        translation('error_title'),
        translation('please_verify_data'),
      );
      return;
    }

    setRxRequestStatus(RequestStatus.loading);

    final result = await authRepository.register(
      registerRequest: RegisterRequestModel(
        full_name: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        password_confirmation: confirmPasswordController.text,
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
      (registerData) async {
        await storage.setAccessToken(value: registerData.accessToken ?? '');
        await storage.setRefreshToken(value: registerData.refreshToken ?? '');
        await storage.setEmail(value: emailController.text.trim());
        await storage.setLoggedIn(value: false);

        //  Get.off(() => const LoginScreen());
        Get.until((route) => route.isFirst);
      },
    );
  }
}
