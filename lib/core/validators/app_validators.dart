import 'package:Ads_app/core/translation/translation_service.dart';

/// مكان واحد لكل الـ RegExp ودوال التحقق من المدخلات بدل تكرارها بالكونترولرات.
class AppValidators {
  AppValidators._();

  static final RegExp emailRegex = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  static final RegExp phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return translation('email_required');
    if (!emailRegex.hasMatch(text)) return translation('email_invalid');
    return null;
  }

  static String? requiredField(String? value, String errorKey) {
    if (value == null || value.trim().isEmpty) return translation(errorKey);
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return translation('password_required');
    if (value.length < 6) return translation('password_min_length');
    return null;
  }

  static String? strongPassword(String? value) {
    if (value == null || value.isEmpty) return translation('password_required');
    if (!passwordRegex.hasMatch(value)) {
      return translation('password_requirements');
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) {
      return translation('confirm_password_required');
    }
    if (value != original) return translation('passwords_not_match');
    return null;
  }

  static String? optionalPhone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    if (!phoneRegex.hasMatch(text.replaceAll(' ', ''))) {
      return translation('phone_invalid');
    }
    return null;
  }
}
