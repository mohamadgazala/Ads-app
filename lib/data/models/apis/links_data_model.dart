class LinksDataModel {
  String? termsUrl;
  String? privacyUrl;

  LinksDataModel({this.termsUrl, this.privacyUrl});

  LinksDataModel.fromJson(Map<String, dynamic> json) {
    termsUrl = json['terms_url'] as String?;
    privacyUrl = json['privacy_url'] as String?;
  }
}
