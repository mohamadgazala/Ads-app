import 'package:Ads_app/core/constants/network_constants.dart';

class HomeEndpoints {
  HomeEndpoints._();

  static final String stats = NetworkConstants.getFullSubRoute('home/stats');
  static final String nearbyDeals =
      NetworkConstants.getFullSubRoute('home/nearby-deals');
  static final String recent = NetworkConstants.getFullSubRoute('home/recent');
}
