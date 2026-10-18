import 'package:Ads_app/core/constants/network_constants.dart';

class HomeEndpoint {
  static String stats = NetworkConstants.getFullSubRoute('home/stats');
  static String nearbydeals = NetworkConstants.getFullSubRoute('home/nearby-deals');
  static String recent = NetworkConstants.getFullSubRoute('home/recent');
  
}