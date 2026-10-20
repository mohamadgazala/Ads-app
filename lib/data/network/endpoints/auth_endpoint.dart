import 'package:Ads_app/core/constants/network_constants.dart';

class AuthEndpoints {
  static String login = NetworkConstants.getFullSubRoute('auth/login');
  static String register = NetworkConstants.getFullSubRoute('auth/register');
  static String forgotPassword = NetworkConstants.getFullSubRoute('auth/forgot-password');
  static String resetPassword = NetworkConstants.getFullSubRoute('auth/reset-password');
  static String social = NetworkConstants.getFullSubRoute('auth/social');
  static String refresh = NetworkConstants.getFullSubRoute('auth/refresh');

}


