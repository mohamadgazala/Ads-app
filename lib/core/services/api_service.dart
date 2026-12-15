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

    final decodedJson = response.body.isNotEmpty
        ? json.decode(response.body) as Map<String, dynamic>
        : <String, dynamic>{};

    if (response.statusCode == 401 && !istry) {
      istry = true;
      try {
        final pending = PendingRequest(
          type: type,
          subRoute: subRoute,
          headers: headers,
          params: params,
          body: body,
        );

        final refreshed = await _refreshSession();

        if (refreshed) {
          // (قديم) headers: pending.headers,
          // (جديد) منحدّث ترويسة Authorization بالتوكن الجديد بدل إعادة إرسال التوكن المنتهي
          final updatedHeaders = _withUpdatedToken(pending.headers);

          final retryResponse = await request(
            type: pending.type,
            subRoute: pending.subRoute,
            params: pending.params,
            body: pending.body,
            headers: updatedHeaders,
          );
          return retryResponse;
        }
      } finally {
        istry = false;
      }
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

  // (جديد) رفع ملفات multipart/form-data (مثل صورة الملف الشخصي PUT /api/users/me/avatar)
  Future<dynamic> multipartRequest({
    required RequestType type,
    required String subRoute,
    required String fileField,
    required String filePath,
    Map<String, String>? headers,
    Map<String, String>? fields,
    Map<String, String>? params,
  }) async {
    final Uri url = Uri.https(baseUrl, subRoute, params);
    final String method = switch (type) {
      RequestType.put => 'PUT',
      RequestType.patch => 'PATCH',
      _ => 'POST',
    };

    final multipartReq = http.MultipartRequest(method, url);

    if (headers != null) {
      final cleanHeaders = Map<String, String>.from(headers);
      // منشيل Content-Type لأن MultipartRequest بيضيف boundary لحاله
      cleanHeaders.remove('Content-Type');
      multipartReq.headers.addAll(cleanHeaders);
    }

    if (fields != null && fields.isNotEmpty) {
      multipartReq.fields.addAll(fields);
    }

    multipartReq.files.add(
      await http.MultipartFile.fromPath(fileField, filePath),
    );

    final streamedResponse = await multipartReq.send();
    final response = await http.Response.fromStream(streamedResponse);

    final decodedJson = response.body.isNotEmpty
        ? json.decode(response.body) as Map<String, dynamic>
        : <String, dynamic>{};

    if (response.statusCode == 401 && !istry) {
      istry = true;
      try {
        final refreshed = await _refreshSession();
        if (refreshed) {
          return await multipartRequest(
            type: type,
            subRoute: subRoute,
            fileField: fileField,
            filePath: filePath,
            headers: _withUpdatedToken(headers),
            fields: fields,
            params: params,
          );
        }
      } finally {
        istry = false;
      }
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

  Future<bool> _refreshSession() async {
    final refreshToken = localStorageService.getRefreshToken();
    if (refreshToken.isEmpty) return false;

    final result = await authRepository.refresh(
      refreshModel: RefreshModel(refreshToken: refreshToken),
    );

    return await result.fold<Future<bool>>(
      (l) async {
        final message = l.isNotEmpty
            ? l.first.message ?? translation('something_went_wrong')
            : translation('something_went_wrong');
        Get.snackbar(translation('error_title'), message);
        return false;
      },
      (r) async {
        await localStorageService.setAccessToken(value: r.accessToken ?? '');
        if (r.refreshToken != null && r.refreshToken!.isNotEmpty) {
          await localStorageService.setRefreshToken(value: r.refreshToken!);
        }
        return true;
      },
    );
  }

  Map<String, String>? _withUpdatedToken(Map<String, String>? headers) {
    if (headers == null) return null;
    final updated = Map<String, String>.from(headers);
    if (updated.containsKey('Authorization')) {
      updated['Authorization'] =
          'Bearer ${localStorageService.getAccessToken()}';
    }
    return updated;
  }
}
