import 'dart:convert';

class AdAttributeModel {
  String? id;
  String? key;
  String? labelAr;
  String? inputType;
  String? optionsJson;
  String? unit;
  bool? isRequired;

  AdAttributeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    key = json['key'];
    labelAr = json['label_ar'];
    inputType = json['input_type'];
    optionsJson = json['options_json'];
    unit = json['unit'];
    isRequired = json['is_required'];
  }

  List<String> get options {
    if (optionsJson == null || optionsJson!.isEmpty) return [];
    try {
      final decoded = jsonDecode(optionsJson!);
      if (decoded is! List) return [];
      return decoded.map((value) => value.toString()).toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}

class AdSubcategoryModel {
  String? id;
  String? categoryId;
  String? nameAr;
  String? nameEn;

  AdSubcategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryId = json['category_id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
  }
}
