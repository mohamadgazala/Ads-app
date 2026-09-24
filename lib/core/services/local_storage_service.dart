import 'dart:convert';
import 'package:Ads_app/core/constants/storage_keys.dart';
import 'package:Ads_app/core/enums/storage_type.dart';
import 'package:Ads_app/data/model/apis/language_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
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

  String getEmail() => get(key: StorageKeys.userEmail) ?? '';

  Future<bool> setEmail({required String value}) {
    return set(
      type: StorageType.string,
      key: StorageKeys.userEmail,
      value: value,
    );
  }

  bool getLoggedIn() => get(key: StorageKeys.loggedIn) ?? false;

  Future<bool> setLoggedIn({required bool value}) {
    return set(type: StorageType.bool, key: StorageKeys.loggedIn, value: value);
  }

  bool getRememberMe() => get(key: StorageKeys.rememberMe) ?? false;

  Future<bool> setRememberMe({required bool value}) {
    return set(
      type: StorageType.bool,
      key: StorageKeys.rememberMe,
      value: value,
    );
  }

  String getAccessToken() => get(key: StorageKeys.accessToken) ?? '';

  Future<bool> setAccessToken({required String value}) {
    return set(
      type: StorageType.string,
      key: StorageKeys.accessToken,
      value: value,
    );
  }

  String getRefreshToken() => get(key: StorageKeys.refreshToken) ?? '';

  Future<bool> setRefreshToken({required String value}) {
    return set(
      type: StorageType.string,
      key: StorageKeys.refreshToken,
      value: value,
    );
  }

  void saveAppLanguage({required LanguageModel langModel}) {
    Map<String, dynamic> data = new Map<String, dynamic>();
    data = LanguageModel.toMap(langModel);
    String language = jsonEncode(data);
    set(
      type: StorageType.string,
      key: StorageKeys.app_language,
      value: language,
    );
  }

  LanguageModel? getAppLanguage() {
    if (sharedPreferences.containsKey(StorageKeys.app_language)) {
      Map<String, dynamic> userMap = jsonDecode(
        get(key: StorageKeys.app_language),
      );
      LanguageModel languageModel = LanguageModel.fromJson(userMap);
      return languageModel;
    } else {
      return LanguageModel(id: "QlE9PQ==", culture: "ar", isActive: true);
    }
  }
}
