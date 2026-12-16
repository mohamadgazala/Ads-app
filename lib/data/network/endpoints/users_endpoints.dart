import 'package:Ads_app/core/constants/network_constants.dart';

class UsersEndpoints {
  UsersEndpoints._();

  static final String me = NetworkConstants.getFullSubRoute('users/me');
  static final String myAds = NetworkConstants.getFullSubRoute('users/me/ads');
  static final String avatar =
      NetworkConstants.getFullSubRoute('users/me/avatar');
  static final String settings =
      NetworkConstants.getFullSubRoute('users/me/settings');
  static final String notificationSettings =
      NetworkConstants.getFullSubRoute('users/me/notification-settings');
}
