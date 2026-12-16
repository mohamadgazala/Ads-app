import 'package:Ads_app/core/constants/network_constants.dart';

class AuthEndpoints {
  AuthEndpoints._();

  static final String login = NetworkConstants.getFullSubRoute('auth/login');
  static final String register =
      NetworkConstants.getFullSubRoute('auth/register');
  static final String forgotPassword =
      NetworkConstants.getFullSubRoute('auth/forgot-password');
  static final String resetPassword =
      NetworkConstants.getFullSubRoute('auth/reset-password');
  static final String social = NetworkConstants.getFullSubRoute('auth/social');
  static final String refresh =
      NetworkConstants.getFullSubRoute('auth/refresh');
  static final String logout = NetworkConstants.getFullSubRoute('auth/logout');
  static final String deleteAccount =
      NetworkConstants.getFullSubRoute('auth/delete-account');
}
