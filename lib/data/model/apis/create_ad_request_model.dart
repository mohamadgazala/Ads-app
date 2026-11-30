class CreateAdRequestModel {
  String? categoryId;
  String? subcategoryId;
  String? governorateId;
  String? title;
  String? description;
  double? price;
  String? currency;
  Map<String, String>? attributes;
  String? contactName;
  String? contactPhone;
  String? locationText;
  String? streetBuilding;
  double? latitude;
  double? longitude;

  CreateAdRequestModel({
    this.categoryId,
    this.subcategoryId,
    this.governorateId,
    this.title,
    this.description,
    this.price,
    this.currency,
    this.attributes,
    this.contactName,
    this.contactPhone,
    this.locationText,
    this.streetBuilding,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'subcategory_id': subcategoryId,
      'governorate_id': governorateId,
      'title': title,
      'description': description,
      'price': price,
      'currency': currency,
      'attributes': attributes,
      'contact_name': contactName,
      'contact_phone': contactPhone,
      'location_text': locationText,
      'street_building': streetBuilding,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    final data = toJson();
    // السيرفر ما بيسمح بتغيير الفئة بعد إنشاء الإعلان.
    data.remove('category_id');
    data.remove('subcategory_id');
    return data;
  }
}

class CreateAdDataModel {
  String? id;
  String? shareSlug;

  CreateAdDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shareSlug = json['share_slug'];
  }
}
