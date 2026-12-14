class SocialRequestModel {
  String? provider;
  String? idToken;

  SocialRequestModel({this.provider, this.idToken});

  SocialRequestModel.fromJson(Map<String, dynamic> json) {
    provider = json['provider'];
    idToken = json['id_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['provider'] = this.provider;
    data['id_token'] = this.idToken;
    return data;
  }
}
