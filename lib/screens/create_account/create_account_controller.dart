import 'package:flutter/material.dart';
import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/screens/login/login_controller.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:get/get.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/model/apis/register_request_model.dart';
import 'package:Ads_app/data/repository/register_repository.dart';
import 'package:Ads_app/screens/login/login_screen.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class CreateAccountController extends BaseController {
  CreateAccountController({
    required this.storage,
    required this.registerRepository,
  });

  final LocalStorageService storage;
  final RegisterRepository registerRepository;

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

    try {
      final result = await registerRepository.register(
        registerRequest: RegisterRequestModel(
          full_name: fullNameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text,
          password_confirmation: confirmPasswordController.text,
        ),
      );

      result.fold(
        (errors) {
          final message = errors.isNotEmpty
              ? errors.first.message ?? translation('something_went_wrong')
              : translation('something_went_wrong');
          Get.snackbar(translation('error_title'), translation(message));
        },
        (registerData) async {
          await storage.setAccessToken(value: registerData.accessToken ?? '');
          await storage.setRefreshToken(value: registerData.refreshToken ?? '');
          await storage.setEmail(value: emailController.text.trim());
          await storage.setLoggedIn(value: false);

          Get.delete<LoginController>();
          Get.off(() => const LoginScreen());
        },
      );
    } catch (e) {
      Get.snackbar(translation('error_title'), translation(e.toString()));
    } finally {
      setRxRequestStatus(RequestStatus.sucsess);
    }
  }
}
