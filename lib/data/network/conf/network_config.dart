import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/enums/request_type.dart';

class NetworkConfig {
  NetworkConfig._();

  static const String authBearer = 'Bearer ';

  static bool get hasToken => localStorageService.getAccessToken().isNotEmpty;

  static Map<String, String> getHeaders({
    bool needAuth = true,
    RequestType type = RequestType.post,
    Map<String, String>? extraHeaders,
  }) {
    final token = localStorageService.getAccessToken();
    final lang = localStorageService.getAppLanguage();
    return {
      'Lang-Id': lang.culture ?? 'ar',
      if (needAuth && token.isNotEmpty) 'Authorization': '$authBearer$token',
      if (type != RequestType.get) 'Content-Type': 'application/json',
      ...?extraHeaders,
    };
  }
}
