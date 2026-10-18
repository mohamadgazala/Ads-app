class NearbyDealsModel {
  String? id;
  String? title;
  int? price;
  String? currency;
  String? status;
  String? thumbnailUrl;
  String? governorateName;
  String? categoryName;
  int? viewsCount;
  bool? isSaved;
  String? createdAt;

  NearbyDealsModel(
      {this.id,
      this.title,
      this.price,
      this.currency,
      this.status,
      this.thumbnailUrl,
      this.governorateName,
      this.categoryName,
      this.viewsCount,
      this.isSaved,
      this.createdAt});

  NearbyDealsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price'];
    currency = json['currency'];
    status = json['status'];
    thumbnailUrl = json['thumbnail_url'];
    governorateName = json['governorate_name'];
    categoryName = json['category_name'];
    viewsCount = json['views_count'];
    isSaved = json['is_saved'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['price'] = this.price;
    data['currency'] = this.currency;
    data['status'] = this.status;
    data['thumbnail_url'] = this.thumbnailUrl;
    data['governorate_name'] = this.governorateName;
    data['category_name'] = this.categoryName;
    data['views_count'] = this.viewsCount;
    data['is_saved'] = this.isSaved;
    data['created_at'] = this.createdAt;
    return data;
  }
}
