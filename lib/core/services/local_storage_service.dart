import 'dart:convert';
import 'package:Ads_app/core/enums/storage_type.dart';
import 'package:Ads_app/data/models/apis/language_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _userEmailKey = 'user_email';
  static const String _rememberMeKey = 'remember_me';
  static const String _loggedInKey = 'loggedIn';
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _appLanguageKey = 'language';
  static const String _darkModeKey = 'dark_mode';

  final SharedPreferences sharedPreferences;
  LocalStorageService({required this.sharedPreferences});

  Future<bool> set({
    required StorageType type,
    required String key,
    required dynamic value,
  }) async {
    switch (type) {
      case StorageType.int:
        return sharedPreferences.setInt(key, value as int);
      case StorageType.string:
        return sharedPreferences.setString(key, value as String);
      case StorageType.bool:
        return sharedPreferences.setBool(key, value as bool);
      case StorageType.double:
        return sharedPreferences.setDouble(key, value as double);
      case StorageType.stringList:
        return sharedPreferences.setStringList(key, value as List<String>);
    }
  }

  dynamic get({required String key}) => sharedPreferences.get(key);

  Future<bool> remove({required String key}) => sharedPreferences.remove(key);

  Future<bool> clear() => sharedPreferences.clear();

  String getEmail() => (get(key: _userEmailKey) as String?) ?? '';

  Future<bool> setEmail({required String value}) =>
      set(type: StorageType.string, key: _userEmailKey, value: value);

  Future<bool> removeEmail() => remove(key: _userEmailKey);

  bool getLoggedIn() => (get(key: _loggedInKey) as bool?) ?? false;

  Future<bool> setLoggedIn({required bool value}) =>
      set(type: StorageType.bool, key: _loggedInKey, value: value);

  Future<bool> removeLoggedIn() => remove(key: _loggedInKey);

  bool getRememberMe() => (get(key: _rememberMeKey) as bool?) ?? false;

  Future<bool> setRememberMe({required bool value}) =>
      set(type: StorageType.bool, key: _rememberMeKey, value: value);

  String getAccessToken() => (get(key: _accessTokenKey) as String?) ?? '';

  Future<bool> setAccessToken({required String value}) =>
      set(type: StorageType.string, key: _accessTokenKey, value: value);

  Future<bool> removeAccessToken() => remove(key: _accessTokenKey);

  String getRefreshToken() => (get(key: _refreshTokenKey) as String?) ?? '';

  Future<bool> setRefreshToken({required String value}) =>
      set(type: StorageType.string, key: _refreshTokenKey, value: value);

  Future<bool> removeRefreshToken() => remove(key: _refreshTokenKey);

  /// تنظيف بيانات الجلسة بدون مسح تفضيلات اللغة والثيم
  Future<void> clearSession() async {
    await removeLoggedIn();
    await removeAccessToken();
    await removeRefreshToken();
  }

  bool getDarkMode() => (get(key: _darkModeKey) as bool?) ?? false;

  Future<bool> setDarkMode({required bool value}) =>
      set(type: StorageType.bool, key: _darkModeKey, value: value);

  Future<void> saveAppLanguage({required LanguageModel langModel}) async {
    final encoded = jsonEncode(LanguageModel.toMap(langModel));
    await set(type: StorageType.string, key: _appLanguageKey, value: encoded);
  }

  LanguageModel getAppLanguage() {
    if (sharedPreferences.containsKey(_appLanguageKey)) {
      final raw = get(key: _appLanguageKey) as String?;
      if (raw != null && raw.isNotEmpty) {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        return LanguageModel.fromJson(map);
      }
    }
    return LanguageModel(id: 'QlE9PQ==', culture: 'ar', isActive: true);
  }
}
