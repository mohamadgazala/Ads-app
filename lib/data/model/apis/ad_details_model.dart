class AdImageModel {
  String? id;
  String? url;
  bool? isPrimary;
  int? sortOrder;

  AdImageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
    isPrimary = json['is_primary'];
    sortOrder = json['sort_order'];
  }
}

class AdSpecModel {
  String? key;
  String? labelAr;
  String? value;
  String? unit;

  AdSpecModel.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    labelAr = json['label_ar'];
    value = json['value'];
    unit = json['unit'];
  }
}

class AdDetailsModel {
  String? id;
  String? title;
  String? description;
  double? price;
  String? currency;
  String? status;
  String? shareSlug;
  String? governorateName;
  String? categoryName;
  String? categoryId;
  String? subcategoryId;
  String? governorateId;
  double? latitude;
  double? longitude;
  String? contactName;
  String? contactPhone;
  String? locationText;
  String? streetBuilding;
  List<AdImageModel>? images;
  List<AdSpecModel>? specs;

  AdDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    price = (json['price'] as num?)?.toDouble();
    currency = json['currency'];
    status = json['status'];
    shareSlug = json['share_slug'];
    governorateName = json['governorate_name'];
    categoryName = json['category_name'];
    categoryId = json['category_id'];
    subcategoryId = json['subcategory_id'];
    governorateId = json['governorate_id'];
    latitude = (json['latitude'] as num?)?.toDouble();
    longitude = (json['longitude'] as num?)?.toDouble();
    contactName = json['contact_name'];
    contactPhone = json['contact_phone'];
    locationText = json['location_text'];
    streetBuilding = json['street_building'];
    images =
        (json['images'] as List?)
            ?.map((e) => AdImageModel.fromJson(e as Map<String, dynamic>))
            .toList();
    specs =
        (json['specs'] as List?)
            ?.map((e) => AdSpecModel.fromJson(e as Map<String, dynamic>))
            .toList();
  }
}
