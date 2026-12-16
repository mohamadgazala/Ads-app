class CategoryModel {
  String? id;
  String? nameAr;
  String? nameEn;
  String? iconUrl;
  String? imageUrl;
  int? adsCount;

  CategoryModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.iconUrl,
    this.imageUrl,
    this.adsCount,
  });

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    nameAr = json['name_ar'] as String?;
    nameEn = json['name_en'] as String?;
    iconUrl = json['icon_url'] as String?;
    imageUrl = json['image_url'] as String?;
    adsCount = json['ads_count'] as int?;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name_ar': nameAr,
    'name_en': nameEn,
    'icon_url': iconUrl,
    'image_url': imageUrl,
    'ads_count': adsCount,
  };
}
