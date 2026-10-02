import 'dart:async';

import 'package:Ads_app/controllers/base_controller.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/ForgotPasswordRequestModel.dart';
import 'package:Ads_app/data/model/apis/ResetPasswordRequestModel.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/view/screens/forget%20password/reset_password_screen.dart';
import 'package:Ads_app/view/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ForgetPasswordController extends BaseController {
  final AuthRepository authRepository;
  ForgetPasswordController({required this.authRepository});
  final GlobalKey<FormState> forgetformKey = GlobalKey<FormState>();
  final GlobalKey<FormState> resestformKey = GlobalKey<FormState>();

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

  int codeLength = 6;
  late int resendSeconds;
  String key = '';
  late final PinInputController pinController;
  RxInt secondsLeft = 0.obs;
  Timer? _timer;

  bool get canResend => secondsLeft.value == 0;

  String get timerText {
    final m = (secondsLeft.value ~/ 60).toString().padLeft(2, '0');
    final s = (secondsLeft.value % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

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

  Future<void> forgetpassword() async {
    final isValid = forgetformKey.currentState?.validate() ?? false;

    if (!isValid) {
      Get.snackbar(
        translation('error_title'),
        translation('please_verify_data'),
      );
      return;
    }

    await _sendCode(isResend: false);
  }

  Future<void> resendCode() async {
    if (!canResend || isLoading) return;
    await _sendCode(isResend: true);
  }

  Future<void> _sendCode({required bool isResend}) async {
    setRxRequestStatus(RequestStatus.loading);

    final result = await authRepository.forgetpassword(
      forgotPasswordRequestModel: ForgotPasswordRequestModel(
        email: emailController.text.trim(),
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
      (forgetpassworddata) {
        key = forgetpassworddata.devCode ?? '';
        resendSeconds = forgetpassworddata.resendAfterSeconds ?? 60;
        debugPrint('dev_token: $key'); //?
        pinController.clear();
        _startTimer();
        if (!isResend) Get.to(() => ResetPasswordScreen());
      },
    );
  }

  // : التايمر
  void _startTimer() {
    _timer?.cancel();
    secondsLeft.value = resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft.value <= 1) {
        secondsLeft.value = 0;
        t.cancel();
      } else {
        secondsLeft.value--;
      }
    });
  }

  void toggleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void toggleShowConfirmPassword() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void gotologinscreen() {
    Get.to(LoginScreen());
  }

  Future<void> resetpassword() async {
    final isValid = resestformKey.currentState?.validate() ?? false;

    if (!isValid) {
      Get.snackbar(
        translation('error_title'),
        translation('please_verify_data'),
      );
      return;
    }

    final code = pinController.text;
    if (code.length < codeLength) {
      pinController.triggerError();
      Get.snackbar(translation('error_title'), translation('code_required'));
      return;
    }

    setRxRequestStatus(RequestStatus.loading);

    final result = await authRepository.resetpassword(
      resetPasswordRequestModel: ResetPasswordRequestModel(
        email: emailController.text,
        code: code, // جديد: الكود اللي كتبه المستخدم بدل key
        newPassword: passwordController.text,
        newPasswordConfirmation: confirmPasswordController.text,
      ),
    );

    setRxRequestStatus(RequestStatus.sucsess);

    result.fold(
      (errors) {
        pinController.triggerError(); //مشان الرجة
        final message = errors.isNotEmpty
            ? errors.first.message ?? translation('something_went_wrong')
            : translation('something_went_wrong');
        Get.snackbar(translation('error_title'), message);
      },
      (resetPassworddata) {
        Get.off(() => LoginScreen());
        emailController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        pinController.clear();
        _timer?.cancel();
        secondsLeft.value = 0;
        key = '';
      },
    );
  }
}
