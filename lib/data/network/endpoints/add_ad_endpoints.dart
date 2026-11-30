import 'package:Ads_app/core/constants/network_constants.dart';

class AddAdEndpoints {
  static String ads = NetworkConstants.getFullSubRoute('ads');
  static String profile = NetworkConstants.getFullSubRoute('users/me');

  static String attributes(String id) =>
      NetworkConstants.getFullSubRoute('categories/$id/attributes');
  static String subcategories(String id) =>
      NetworkConstants.getFullSubRoute('categories/$id/subcategories');
  static String details(String id) =>
      NetworkConstants.getFullSubRoute('ads/$id');
  static String images(String id) =>
      NetworkConstants.getFullSubRoute('ads/$id/images');
  static String image(String id, String imageId) =>
      NetworkConstants.getFullSubRoute('ads/$id/images/$imageId');
}
