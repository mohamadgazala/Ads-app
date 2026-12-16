import 'dart:convert';

class LanguageModel {
  String? id;
  String? name;
  String? culture;
  bool? rtl;
  late bool isActive;
  bool? defaultLanguage;
  String? iconUrl;

  LanguageModel({
    this.id,
    this.name,
    this.culture,
    this.rtl,
    required this.isActive,
    this.defaultLanguage,
    this.iconUrl,
  });

  LanguageModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String?;
    name = json['name'] as String?;
    culture = json['culture'] as String?;
    rtl = json['rtl'] as bool?;
    isActive = (json['isActive'] as bool?) ?? true;
    defaultLanguage = json['default'] as bool?;
    iconUrl = json['iconUrl'] as String?;
  }

  static Map<String, dynamic> toMap(LanguageModel language) => {
    'id': language.id,
    'name': language.name,
    'culture': language.culture,
    'isActive': language.isActive,
    'rtl': language.rtl,
    'defaultLanguage': language.defaultLanguage,
    'iconUrl': language.iconUrl,
  };

  static String encode(List<LanguageModel> languages) => json.encode(
    languages.map<Map<String, dynamic>>(LanguageModel.toMap).toList(),
  );

  static List<LanguageModel> decode(String raw) =>
      (json.decode(raw) as List<dynamic>)
          .map<LanguageModel>(
            (item) => LanguageModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
}
