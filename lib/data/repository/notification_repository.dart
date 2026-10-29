import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/notification_endpoints.dart';

class NotificationRepository {
  final ApiService apiService;
  NotificationRepository({required this.apiService});
  Future<Either<List<ErrorModel>, Unit>> registerDevice({
    required String token,
    required String platform,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.post,
            subRoute: NotificationEndpoints.devices,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: true,
            ),
            body: {'token': token, 'platform': platform},
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              return const Right(unit);
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> unregisterDevice({
    required String token,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.delete,
            subRoute: NotificationEndpoints.deleteDevice(token),
            headers: NetworkConfig.getHeaders(
              type: RequestType.delete,
              needAuth: true,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              return const Right(unit);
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
