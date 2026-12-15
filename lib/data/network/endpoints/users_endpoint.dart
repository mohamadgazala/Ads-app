import 'package:Ads_app/core/constants/network_constants.dart';

class UsersEndpoints {
  static String me = NetworkConstants.getFullSubRoute('users/me');
  static String myAds = NetworkConstants.getFullSubRoute('users/me/ads');
  static String avatar = NetworkConstants.getFullSubRoute('users/me/avatar');
  static String settings = NetworkConstants.getFullSubRoute(
    'users/me/settings',
  );
  static String notificationSettings = NetworkConstants.getFullSubRoute(
    'users/me/notification-settings',
  );
}
