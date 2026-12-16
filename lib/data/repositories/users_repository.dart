import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/notification_settings_model.dart';
import 'package:Ads_app/data/models/apis/profile_model.dart';
import 'package:Ads_app/data/models/apis/update_me_request_model.dart';
import 'package:Ads_app/data/models/apis/update_settings_request_model.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/users_endpoints.dart';
import 'package:dartz/dartz.dart';

class UsersRepository {
  final ApiService apiService;
  UsersRepository({required this.apiService});

  Future<Either<List<ErrorModel>, ProfileModel>> getMe() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: UsersEndpoints.me,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: true,
        ),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(ProfileModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdCardModel>>> getMyAds({
    String? status,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: UsersEndpoints.myAds,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: true,
        ),
        params: {
          if (status != null && status.isNotEmpty) 'status': status,
        },
      );
      final common = CommonResponse<List<dynamic>>.fromJson(response);
      if (common.getStatus) {
        final list = (common.data ?? [])
            .map((e) => AdCardModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return Right(list);
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> updateMe({
    required UpdateMeRequestModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.patch,
        subRoute: UsersEndpoints.me,
        headers: NetworkConfig.getHeaders(
          type: RequestType.patch,
          needAuth: true,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(UserModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> uploadAvatar({
    required String filePath,
  }) async {
    try {
      final response = await apiService.multipartRequest(
        type: RequestType.put,
        subRoute: UsersEndpoints.avatar,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: true,
        ),
        fileField: 'file',
        filePath: filePath,
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(UserModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> updateSettings({
    required UpdateSettingsRequestModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.put,
        subRoute: UsersEndpoints.settings,
        headers: NetworkConfig.getHeaders(
          type: RequestType.put,
          needAuth: true,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(UserModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, NotificationSettingsModel>>
  getNotificationSettings() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: UsersEndpoints.notificationSettings,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: true,
        ),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(NotificationSettingsModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, NotificationSettingsModel>>
  updateNotificationSettings({
    required NotificationSettingsModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.put,
        subRoute: UsersEndpoints.notificationSettings,
        headers: NetworkConfig.getHeaders(
          type: RequestType.put,
          needAuth: true,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(NotificationSettingsModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
