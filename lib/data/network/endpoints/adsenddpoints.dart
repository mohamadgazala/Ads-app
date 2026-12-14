import 'package:Ads_app/core/constants/network_constants.dart';

class AdsEndpoints {
  static String ads = NetworkConstants.getFullSubRoute('ads');
  static String savedAds = NetworkConstants.getFullSubRoute('users/me/saved-ads');
  static String save(String id) =>
      NetworkConstants.getFullSubRoute('ads/$id/save');
}
