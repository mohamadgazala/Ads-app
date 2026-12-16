class UpdateSettingsRequestModel {
  final String? locale;
  final bool? darkMode;

  const UpdateSettingsRequestModel({this.locale, this.darkMode});

  Map<String, dynamic> toJson() => {
    if (locale != null) 'locale': locale,
    if (darkMode != null) 'dark_mode': darkMode,
  };
}
