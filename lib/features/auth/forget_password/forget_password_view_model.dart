import 'dart:async';
import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/request_status.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/forgot_password_request_model.dart';
import 'package:Ads_app/data/models/apis/reset_password_request_model.dart';
import 'package:Ads_app/data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ForgetPasswordViewModel extends BaseViewModel {
  ForgetPasswordViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.authRepository,
    required this.navigationService,
  });

  final AuthRepository authRepository;
  final NavigationService navigationService;

  final GlobalKey<FormState> forgetFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> resetFormKey = GlobalKey<FormState>();

  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  late final PinInputController pinController;

  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final RxInt secondsLeft = 0.obs;

  static const int codeLength = 6;
  int _resendSeconds = 60;
  String devCode = '';
  Timer? _timer;

  bool get canResend => secondsLeft.value == 0;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    pinController = PinInputController();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    _timer?.cancel();
    pinController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void goToLogin() => navigationService.goToLogin();

  Future<void> forgetPassword() async {
    final isValid = forgetFormKey.currentState?.validate() ?? false;
    if (!isValid) {
      showErrorMessage(translation('please_verify_data'));
      return;
    }
    await _sendCode(isResend: false);
  }

  Future<void> resendCode() async {
    if (!canResend || isLoading) return;
    await _sendCode(isResend: true);
  }

  Future<void> resetPassword() async {
    final isValid = resetFormKey.currentState?.validate() ?? false;
    if (!isValid) {
      showErrorMessage(translation('please_verify_data'));
      return;
    }

    final code = pinController.text;
    if (code.length < codeLength) {
      pinController.triggerError();
      showErrorMessage(translation('code_required'));
      return;
    }

    setRxRequestStatus(RequestStatus.loading);
    final result = await authRepository.resetPassword(
      request: ResetPasswordRequestModel(
        email: emailController.text.trim(),
        code: code,
        newPassword: passwordController.text,
        newPasswordConfirmation: confirmPasswordController.text,
      ),
    );
    setRxRequestStatus(RequestStatus.success);

    result.fold(
      (errors) {
        pinController.triggerError();
        showError(errors);
      },
      (_) {
        _resetFields();
        navigationService.goToLogin();
      },
    );
  }

  Future<void> _sendCode({required bool isResend}) async {
    setRxRequestStatus(RequestStatus.loading);
    final result = await authRepository.forgotPassword(
      request: ForgotPasswordRequestModel(email: emailController.text.trim()),
    );
    setRxRequestStatus(RequestStatus.success);

    result.fold(showError, (data) {
      devCode = data.devCode ?? '';
      _resendSeconds = data.resendAfterSeconds ?? 60;
      debugPrint('dev_token: $devCode');
      pinController.clear();
      _startTimer();
      if (!isResend) navigationService.pushResetPassword();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    secondsLeft.value = _resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft.value <= 1) {
        secondsLeft.value = 0;
        t.cancel();
      } else {
        secondsLeft.value--;
      }
    });
  }

  void _resetFields() {
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    pinController.clear();
    _timer?.cancel();
    secondsLeft.value = 0;
    devCode = '';
  }
}
