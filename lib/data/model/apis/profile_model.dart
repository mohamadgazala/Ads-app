import 'package:Ads_app/data/model/apis/user_model.dart';

class ProfileModel {
  UserModel? user;
  int? activeAdsCount;
  int? totalViews;
  int? soldCount;

  ProfileModel({
    this.user,
    this.activeAdsCount,
    this.totalViews,
    this.soldCount,
  });

  ProfileModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
    activeAdsCount = json['active_ads_count'];
    totalViews = json['total_views'];
    soldCount = json['sold_count'];
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user?.toJson(),
      'active_ads_count': activeAdsCount,
      'total_views': totalViews,
      'sold_count': soldCount,
    };
  }
}
