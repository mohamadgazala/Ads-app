class GovernorateModel {
  String? id;
  String? nameAr;
  String? nameEn;
  String? imageUrl;

  GovernorateModel({this.id, this.nameAr, this.nameEn, this.imageUrl});

  GovernorateModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    nameAr = json['name_ar'] as String?;
    nameEn = json['name_en'] as String?;
    imageUrl = json['image_url'] as String?;
  }
}
