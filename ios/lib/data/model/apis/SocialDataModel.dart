import 'package:Ads_app/data/model/apis/user_model.dart';

class SocialDataModel {
  String? accessToken;
  String? refreshToken;
  UserModel? user;

  SocialDataModel({this.accessToken, this.refreshToken, this.user});

  SocialDataModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
  }
}
