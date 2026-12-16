import 'package:Ads_app/data/models/error/error_model.dart';

class CommonResponse<T> {
  int? statusCode;
  T? data;
  String? requestId;
  String? extraCode;
  List<ErrorModel>? errors;

  CommonResponse.fromJson(Map<String, dynamic> json) {
    try {
      statusCode = json['statusCode'] as int?;
      final response = json['response'] as Map<String, dynamic>? ?? {};
      extraCode = (response['extraCode'] as String?) ?? '';
      requestId = (response['requestId'] as String?) ?? '';

      if (getStatus) {
        data = response['data'] as T?;
      } else {
        final rawErrors = response['errors'];
        if (rawErrors is List && rawErrors.isNotEmpty) {
          errors = rawErrors
              .map((v) => ErrorModel.fromJson(v as Map<String, dynamic>))
              .toList();
        } else {
          errors = [_statusFallbackError(statusCode)];
        }
      }
    } catch (e) {
      errors = [ErrorModel(message: e.toString())];
    }
  }

  ErrorModel _statusFallbackError(int? code) {
    switch (code) {
      case 400:
        return ErrorModel(message: '400_status_error_message');
      case 401:
        return ErrorModel(message: '401_status_error_message');
      case 404:
        return ErrorModel(message: '404_status_error_message');
      case 500:
        return ErrorModel(message: '500_status_error_message');
      case 503:
        return ErrorModel(message: '503_status_error_message');
      default:
        return ErrorModel(message: 'call_unknown_error');
    }
  }

  int get getStatusCode => statusCode ?? 0;

  bool get getStatus =>
      statusCode == 200 || statusCode == 201 || statusCode == 204;

  T get getData => data as T;

  List<ErrorModel> get getError => errors ?? [];
}
