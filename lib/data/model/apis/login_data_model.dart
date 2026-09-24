import 'package:Ads_app/data/model/apis/user_model.dart';

class LoginDataModel {
  String? accessToken;
  String? refreshToken;
  UserModel? user;

  LoginDataModel({this.accessToken, this.refreshToken, this.user});

  LoginDataModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
  }
}
