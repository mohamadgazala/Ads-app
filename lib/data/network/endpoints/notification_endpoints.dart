import 'package:Ads_app/core/constants/network_constants.dart';

class NotificationEndpoints {
  static String devices = NetworkConstants.getFullSubRoute('devices');
  static String deleteDevice(String token) => NetworkConstants.getFullSubRoute('devices/$token');
}
