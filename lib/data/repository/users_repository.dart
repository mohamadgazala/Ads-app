import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/notification_settings_model.dart';
import 'package:Ads_app/data/model/apis/profile_model.dart';
import 'package:Ads_app/data/model/apis/update_me_request_model.dart';
import 'package:Ads_app/data/model/apis/update_settings_request_model.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/users_endpoint.dart';
import 'package:dartz/dartz.dart';

class UsersRepository {
  final ApiService apiService;
  UsersRepository({required this.apiService});

  Future<Either<List<ErrorModel>, ProfileModel>> getMe() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: UsersEndpoints.me,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: true,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(ProfileModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdCardModel>>> getMyAds({
    String? status,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: UsersEndpoints.myAds,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: true,
            ),
            params: {
              if (status != null && status.isNotEmpty) 'status': status,
            },
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = (commonResponse.data as List<dynamic>? ?? []);
              final list = data
                  .map((e) => AdCardModel.fromJson(e as Map<String, dynamic>))
                  .toList();
              return Right(list);
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> updateMe({
    required UpdateMeRequestModel request,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.patch,
            subRoute: UsersEndpoints.me,
            headers: NetworkConfig.getHeaders(
              type: RequestType.patch,
              needAuth: true,
            ),
            body: request.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(UserModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> uploadAvatar({
    required String filePath,
  }) async {
    try {
      return await apiService
          .multipartRequest(
            type: RequestType.put,
            subRoute: UsersEndpoints.avatar,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: true,
            ),
            fileField: 'file',
            filePath: filePath,
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(UserModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> updateSettings({
    required UpdateSettingsRequestModel request,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.put,
            subRoute: UsersEndpoints.settings,
            headers: NetworkConfig.getHeaders(
              type: RequestType.put,
              needAuth: true,
            ),
            body: request.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(UserModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, NotificationSettingsModel>>
  getNotificationSettings() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: UsersEndpoints.notificationSettings,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: true,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(NotificationSettingsModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, NotificationSettingsModel>>
  updateNotificationSettings({
    required NotificationSettingsModel request,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.put,
            subRoute: UsersEndpoints.notificationSettings,
            headers: NetworkConfig.getHeaders(
              type: RequestType.put,
              needAuth: true,
            ),
            body: request.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(NotificationSettingsModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
