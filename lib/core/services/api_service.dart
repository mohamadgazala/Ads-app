import 'dart:convert';
import 'package:Ads_app/core/constants/network_constants.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/refresh_model.dart';
import 'package:Ads_app/data/network/endpoints/auth_endpoints.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = NetworkConstants.baseUrl;

  /// عملية تجديد التوكن الجارية (إن وجدت). لو 5 طلبات أخدوا 401 بنفس اللحظة كلهم
  /// بيستنوا نفس العملية بدل ما كل واحد يجدد لحاله (وهيك ما بتفشل الطلبات التانية).
  Future<bool>? _refreshFuture;

  Future<Map<String, dynamic>> request({
    required RequestType type,
    required String subRoute,
    Map<String, String>? headers,
    Map<String, String>? params,
    Map<String, dynamic>? body,

    /// داخلي: true لما نعيد إرسال الطلب بعد تجديد التوكن (لمنع التكرار اللانهائي)
    bool isRetry = false,
  }) async {
    final Uri url = Uri.https(baseUrl, subRoute, params);

    final http.Response response = switch (type) {
      RequestType.get => await http.get(url, headers: headers),
      RequestType.post => await http.post(
        url,
        headers: headers,
        body: body != null ? json.encode(body) : null,
      ),
      RequestType.put => await http.put(
        url,
        headers: headers,
        body: body != null ? json.encode(body) : null,
      ),
      RequestType.patch => await http.patch(
        url,
        headers: headers,
        body: body != null ? json.encode(body) : null,
      ),
      RequestType.delete => await http.delete(url, headers: headers),
    };

    // انتهت صلاحية التوكن؟ منجدد مرة وحدة ومنعيد نفس الطلب
    if (await _refreshedAfterUnauthorized(
      response.statusCode,
      subRoute: subRoute,
      isRetry: isRetry,
    )) {
      return request(
        type: type,
        subRoute: subRoute,
        params: params,
        body: body,
        headers: _withUpdatedToken(headers),
        isRetry: true,
      );
    }

    return _wrapResponse(response.statusCode, _safeDecode(response.body));
  }

  /// رفع ملفات multipart/form-data (مثل صورة البروفايل أو صور الإعلانات)
  Future<Map<String, dynamic>> multipartRequest({
    required RequestType type,
    required String subRoute,
    required String fileField,
    required String filePath,
    Map<String, String>? headers,
    Map<String, String>? fields,
    Map<String, String>? params,
    bool isRetry = false,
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
      // MultipartRequest بيضيف Content-Type مع الـ boundary تلقائياً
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

    if (await _refreshedAfterUnauthorized(
      response.statusCode,
      subRoute: subRoute,
      isRetry: isRetry,
    )) {
      return multipartRequest(
        type: type,
        subRoute: subRoute,
        fileField: fileField,
        filePath: filePath,
        headers: _withUpdatedToken(headers),
        fields: fields,
        params: params,
        isRetry: true,
      );
    }

    return _wrapResponse(response.statusCode, _safeDecode(response.body));
  }

  /// true = جدّدنا التوكن بنجاح وبنقدر نعيد الطلب.
  Future<bool> _refreshedAfterUnauthorized(
    int statusCode, {
    required String subRoute,
    required bool isRetry,
  }) async {
    if (statusCode != 401 || isRetry || subRoute == AuthEndpoints.refresh) {
      return false;
    }
    // ما في جلسة أصلاً (مثلاً "كلمة المرور غلط" بشاشة الدخول): هاد 401 عادي مو انتهاء توكن
    if (localStorageService.getRefreshToken().isEmpty) return false;

    return _refreshFuture ??= _refreshSession().whenComplete(
      () => _refreshFuture = null,
    );
  }

  Future<bool> _refreshSession() async {
    final result = await authRepository.refresh(
      refreshModel: RefreshModel(
        refreshToken: localStorageService.getRefreshToken(),
      ),
    );

    return result.fold<Future<bool>>(
      (errors) async {
        // التجديد فشل: الجلسة منتهية، منطلّع المستخدم لشاشة الدخول
        await sessionService.clear();
        feedbackService.showError(translation('session_expired'));
        navigationService.goToLogin();
        return false;
      },
      (data) async {
        await localStorageService.setAccessToken(value: data.accessToken ?? '');
        if (data.refreshToken != null && data.refreshToken!.isNotEmpty) {
          await localStorageService.setRefreshToken(value: data.refreshToken!);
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

  Map<String, dynamic> _safeDecode(String body) {
    if (body.isEmpty) return <String, dynamic>{};
    try {
      final decoded = json.decode(body);
      return decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } catch (_) {
      return <String, dynamic>{};
    }
  }

  Map<String, dynamic> _wrapResponse(
    int statusCode,
    Map<String, dynamic> decodedJson,
  ) {
    return {
      'statusCode': statusCode,
      'response': {
        'data': decodedJson['data'],
        'extraCode': decodedJson['extra_code'] ?? '',
        'requestId': decodedJson['request_id'] ?? '',
        'errors': decodedJson['errors'],
      },
    };
  }
}
