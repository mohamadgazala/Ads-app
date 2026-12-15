import 'dart:convert';
import 'package:Ads_app/core/enums/storage_type.dart';
import 'package:Ads_app/data/model/apis/language_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  // ---- Keys ----
  static const String _userEmailKey = 'user_email';
  static const String _rememberMeKey = 'remember_me';
  static const String _loggedInKey = 'loggedIn';
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _appLanguageKey = 'language';
  // (جديد) مفتاح حفظ وضع الثيم الداكن محلياً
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
        return await sharedPreferences.setInt(key, value as int);
      case StorageType.string:
        return await sharedPreferences.setString(key, value as String);
      case StorageType.bool:
        return await sharedPreferences.setBool(key, value as bool);
      case StorageType.double:
        return await sharedPreferences.setDouble(key, value as double);
      case StorageType.stringList:
        return await sharedPreferences.setStringList(
          key,
          value as List<String>,
        );
    }
  }

  dynamic get({required String key}) {
    return sharedPreferences.get(key);
  }

  Future<bool> remove({required String key}) async {
    return await sharedPreferences.remove(key);
  }

  Future<bool> clear() async {
    return await sharedPreferences.clear();
  }

  String getEmail() => get(key: _userEmailKey) ?? '';

  Future<bool> setEmail({required String value}) {
    return set(
      type: StorageType.string,
      key: _userEmailKey,
      value: value,
    );
  }

  Future<bool> removeEmail() => remove(key: _userEmailKey);

  Future<bool> removeLoggedIn() => remove(key: _loggedInKey);

  bool getLoggedIn() => get(key: _loggedInKey) ?? false;

  Future<bool> setLoggedIn({required bool value}) {
    return set(type: StorageType.bool, key: _loggedInKey, value: value);
  }

  bool getRememberMe() => get(key: _rememberMeKey) ?? false;

  Future<bool> setRememberMe({required bool value}) {
    return set(
      type: StorageType.bool,
      key: _rememberMeKey,
      value: value,
    );
  }

  String getAccessToken() => get(key: _accessTokenKey) ?? '';

  Future<bool> setAccessToken({required String value}) {
    return set(
      type: StorageType.string,
      key: _accessTokenKey,
      value: value,
    );
  }

  Future<bool> removeAccessToken() => remove(key: _accessTokenKey);

  String getRefreshToken() => get(key: _refreshTokenKey) ?? '';

  Future<bool> setRefreshToken({required String value}) {
    return set(
      type: StorageType.string,
      key: _refreshTokenKey,
      value: value,
    );
  }

  Future<bool> removeRefreshToken() => remove(key: _refreshTokenKey);

  // (جديد) تنظيف بيانات الجلسة عند تسجيل الخروج أو حذف الحساب بدون مسح تفضيلات اللغة والثيم
  Future<void> clearSession() async {
    await removeLoggedIn();
    await removeAccessToken();
    await removeRefreshToken();
  }

  // (جديد) قراءة وحفظ حالة الوضع الداكن
  bool getDarkMode() => get(key: _darkModeKey) ?? false;

  Future<bool> setDarkMode({required bool value}) {
    return set(type: StorageType.bool, key: _darkModeKey, value: value);
  }

  void saveAppLanguage({required LanguageModel langModel}) {
    Map<String, dynamic> data = <String, dynamic>{};
    data = LanguageModel.toMap(langModel);
    String language = jsonEncode(data);
    set(
      type: StorageType.string,
      key: _appLanguageKey,
      value: language,
    );
  }

  LanguageModel? getAppLanguage() {
    if (sharedPreferences.containsKey(_appLanguageKey)) {
      Map<String, dynamic> userMap = jsonDecode(
        get(key: _appLanguageKey),
      );
      LanguageModel languageModel = LanguageModel.fromJson(userMap);
      return languageModel;
    } else {
      return LanguageModel(id: "QlE9PQ==", culture: "ar", isActive: true);
    }
  }
}
