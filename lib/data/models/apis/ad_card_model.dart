class AdCardModel {
  String? id;
  String? title;
  double? price;
  String? currency;
  String? status;
  String? thumbnailUrl;
  String? governorateName;
  String? categoryName;
  int? viewsCount;
  bool? isSaved;
  String? createdAt;

  AdCardModel({
    this.id,
    this.title,
    this.price,
    this.currency,
    this.status,
    this.thumbnailUrl,
    this.governorateName,
    this.categoryName,
    this.viewsCount,
    this.isSaved,
    this.createdAt,
  });

  AdCardModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    title = json['title'] as String?;
    price = (json['price'] as num?)?.toDouble();
    currency = json['currency'] as String?;
    status = json['status'] as String?;
    thumbnailUrl = json['thumbnail_url'] as String?;
    governorateName = json['governorate_name'] as String?;
    categoryName = json['category_name'] as String?;
    viewsCount = json['views_count'] as int?;
    isSaved = json['is_saved'] as bool?;
    createdAt = json['created_at'] as String?;
  }
}
