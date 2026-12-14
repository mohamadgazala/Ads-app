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
    id = json['id'];
    title = json['title'];
    price = (json['price'] as num?)?.toDouble();
    currency = json['currency'];
    status = json['status'];
    thumbnailUrl = json['thumbnail_url'];
    governorateName = json['governorate_name'];
    categoryName = json['category_name'];
    viewsCount = json['views_count'];
    isSaved = json['is_saved'];
    createdAt = json['created_at'];
  }
}
