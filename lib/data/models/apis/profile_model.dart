import 'package:Ads_app/data/models/apis/user_model.dart';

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
    user = json['user'] != null
        ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
        : null;
    activeAdsCount = json['active_ads_count'] as int?;
    totalViews = json['total_views'] as int?;
    soldCount = json['sold_count'] as int?;
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'active_ads_count': activeAdsCount,
    'total_views': totalViews,
    'sold_count': soldCount,
  };
}
