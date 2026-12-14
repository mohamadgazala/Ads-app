import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/enums/requst_type.dart';

class NetworkConfig {
  static const String Auth_Bearer = "Bearer ";

  static bool get hasToken => localStorageService.getAccessToken().isNotEmpty;

  static Map<String, String> getHeaders({
    bool? needAuth = true,
    RequestType? type = RequestType.post,
    Map<String, String>? extraHeaders,
  }) {
    final token = localStorageService.getAccessToken();
    final lang = localStorageService.getAppLanguage();
    return {
      'Lang-Id': lang!.culture ?? '',
      // 'Currency-Id': storage.getAppCurrency()?.id ?? '',
      // 'Device-Id': '${packageInfoService.androidId}',
      // 'Time-Zone-Offset':
      //     '${DateTime.now().timeZoneOffset.inSeconds.toString()}',
      if (needAuth!) 'Authorization': '$Auth_Bearer$token',
      if (type != RequestType.get) 'Content-Type': 'application/json',

      ...extraHeaders ?? {},
    };
  }
}

// List<ErrorModel> getError(String e) {
//   List<ErrorModel> errors = [];
//   ErrorModel errorModel = ErrorModel(key: 'e', message: e.toString());
//   errors.add(errorModel);
//   return errors;
// }
