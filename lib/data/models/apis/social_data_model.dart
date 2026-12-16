import 'package:Ads_app/data/models/apis/user_model.dart';

class SocialDataModel {
  String? accessToken;
  String? refreshToken;
  UserModel? user;

  SocialDataModel({this.accessToken, this.refreshToken, this.user});

  SocialDataModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'] as String?;
    refreshToken = json['refresh_token'] as String?;
    user = json['user'] != null
        ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
        : null;
  }
}
