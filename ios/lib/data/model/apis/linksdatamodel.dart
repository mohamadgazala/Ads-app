class LinksDataModel {
  String? termsUrl;
  String? privacyUrl;

  LinksDataModel({this.termsUrl, this.privacyUrl});

  LinksDataModel.fromJson(Map<String, dynamic> json) {
    termsUrl = json['terms_url'];
    privacyUrl = json['privacy_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['terms_url'] = this.termsUrl;
    data['privacy_url'] = this.privacyUrl;
    return data;
  }
}
