class CategoriesModel {
  String? id;
  String? nameAr;
  String? nameEn;
  String? iconUrl;
  String? imageUrl;
  int? adsCount;

  CategoriesModel(
      {this.id,
      this.nameAr,
      this.nameEn,
      this.iconUrl,
      this.imageUrl,
      this.adsCount});

  CategoriesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    iconUrl = json['icon_url'];
    imageUrl = json['image_url'];
    adsCount = json['ads_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name_ar'] = this.nameAr;
    data['name_en'] = this.nameEn;
    data['icon_url'] = this.iconUrl;
    data['image_url'] = this.imageUrl;
    data['ads_count'] = this.adsCount;
    return data;
  }
}
