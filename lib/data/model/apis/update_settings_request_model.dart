class UpdateSettingsRequestModel {
  String? locale;
  bool? darkMode;

  UpdateSettingsRequestModel({this.locale, this.darkMode});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (locale != null) data['locale'] = locale;
    if (darkMode != null) data['dark_mode'] = darkMode;
    return data;
  }
}
