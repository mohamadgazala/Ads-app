import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/request_status.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/register_request_model.dart';
import 'package:Ads_app/data/repositories/auth_repository.dart';
import 'package:Ads_app/data/repositories/content_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountViewModel extends BaseViewModel {
  CreateAccountViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.storage,
    required this.authRepository,
    required this.contentRepository,
    required this.navigationService,
  });

  final LocalStorageService storage;
  final AuthRepository authRepository;
  final ContentRepository contentRepository;
  final NavigationService navigationService;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController fullNameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;

  String termsUrl = '';
  String privacyUrl = '';

  @override
  void onInit() {
    super.onInit();
    fullNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    _loadLinks();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> _loadLinks() async {
    final result = await contentRepository.links();
    result.fold((_) {}, (data) {
      termsUrl = data.termsUrl ?? '';
      privacyUrl = data.privacyUrl ?? '';
    });
  }

  void openWebPage(String url, String title) {
    if (url.isEmpty) {
      showErrorMessage(translation('something_went_wrong'));
      return;
    }
    navigationService.pushWebView(url: url, title: title);
  }

  Future<void> createAccount() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      showErrorMessage(translation('please_verify_data'));
      return;
    }

    setRxRequestStatus(RequestStatus.loading);
    final result = await authRepository.register(
      registerRequest: RegisterRequestModel(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        passwordConfirmation: confirmPasswordController.text,
      ),
    );
    setRxRequestStatus(RequestStatus.success);

    await result.fold<Future<void>>(
      (errors) async => showError(errors),
      (_) async {
        await storage.setEmail(value: emailController.text.trim());
        await storage.setLoggedIn(value: false);
        navigationService.goToLogin();
      },
    );
  }
}
