import 'package:Ads_app/data/model/apis/user_model.dart';

class RegisterDataModel {
  String? accessToken;
  String? refreshToken;
  UserModel? user;

  RegisterDataModel({this.accessToken, this.refreshToken, this.user});

  RegisterDataModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
  }
}
