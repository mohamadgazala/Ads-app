import 'dart:convert';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/refreshmodel.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:http/http.dart' as http;

bool istry = false;

class PendingRequest {
  final RequestType type;
  final String subRoute;
  final Map<String, String>? headers;
  final Map<String, String>? params;
  final Map<String, dynamic>? body;

  PendingRequest({
    required this.type,
    required this.subRoute,
    this.headers,
    this.params,
    this.body,
  });
}

class ApiService {
  final String baseUrl = 'ads-api.digisou-ltd.com';

  //static const String baseApi = '/api/v2/';

  Future<dynamic> request({
    required RequestType type,
    required String subRoute,
    Map<String, String>? headers,
    Map<String, String>? params,
    Map<String, dynamic>? body,
  }) async {
    //Uri url = Uri.https(baseUrl, baseApi + subRoute, params);
    Uri url = Uri.https(baseUrl, subRoute, params);

    http.Response response;

    switch (type) {
      case RequestType.get:
        response = await http.get(url, headers: headers);

      case RequestType.post:
        response = await http.post(
          url,
          headers: headers,
          body: json.encode(body),
        );

      case RequestType.put:
        response = await http.put(
          url,
          headers: headers,
          body: json.encode(body),
        );

      case RequestType.patch:
        response = await http.patch(
          url,
          headers: headers,
          body: json.encode(body),
        );

      case RequestType.delete:
        response = await http.delete(url, headers: headers);
    }
    // final decodedJson = json.decode(response.body);
    // final x = {
    //   "statusCode": response.statusCode,
    //   "response": {"data": decodedJson, "extraCode": "", "requestId": ""},
    // };
    // return (x);

    final decodedJson = response.body.isNotEmpty
        ? json.decode(response.body) as Map<String, dynamic>
        : <String, dynamic>{};

    if (response.statusCode == 401 && !istry) {
      istry = true;

      final pending = PendingRequest(
        type: type,
        subRoute: subRoute,
        headers: headers,
        params: params,
        body: body,
      );

      final result = await authRepository.refresh(
        refreshModel: RefreshModel(
          refreshToken: localStorageService.getRefreshToken(),
        ),
      );

      final refreshed = await result.fold<Future<bool>>(
        (l) async {
          final message = l.isNotEmpty
              ? l.first.message ?? translation('something_went_wrong')
              : translation('something_went_wrong');
          Get.snackbar(translation('error_title'), message);
          return false;
        },
        (r) async {
          await localStorageService.setAccessToken(value: r.accessToken ?? '');
          await localStorageService.setRefreshToken(value: r.refreshToken!);

          return true;
        },
      );

      if (refreshed) {
        final retryResponse = await request(
          type: pending.type,
          subRoute: pending.subRoute,
          params: pending.params,
          body: pending.body,
          // (قديم) headers: pending.headers,
          // (جديد) الإعادة لازم تكون بالتوكن الجديد مو القديم
          headers: {
            ...?pending.headers,
            if (pending.headers?.containsKey('Authorization') ?? false)
              'Authorization':
                  'Bearer ${localStorageService.getAccessToken()}',
          },
        );
        istry = false;
        return retryResponse;
      }

      istry = false;
    }

    return {
      "statusCode": response.statusCode,
      "response": {
        "data": decodedJson["data"],
        "extraCode": decodedJson["extra_code"] ?? "",
        "requestId": decodedJson["request_id"] ?? "",
        "errors": decodedJson["errors"],
      },
    };
  }
}


  // Uri get fullUrl (String subRoute)=>Uri.https(baseUrl, subRoute);

  // Uri getFullUrl(String subRoute) {
  //   return Uri.https(baseUrl, subRoute);
  // }

