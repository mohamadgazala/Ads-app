import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/statsmodel.dart';
import 'package:Ads_app/data/network/endpoints/home_endpoint.dart';
import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';

class HomeRepository {
  final ApiService apiService;
  HomeRepository({required this.apiService});

  Future<Either<List<ErrorModel>, StatsModel>> stats() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: HomeEndpoint.stats,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              final StatsModel model = StatsModel.fromJson(data);
              return Right(model);
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdCardModel>>> nearbyDeals({
    String? governorateId,
    double? lat,
    double? lng,
    int limit = 10,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: HomeEndpoint.nearbydeals,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
            params: {
              if (governorateId != null) 'governorate_id': governorateId,
              if (lat != null) 'lat': lat.toString(),
              if (lng != null) 'lng': lng.toString(),
              'limit': limit.toString(),
            },
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as List<dynamic>? ?? [];
              final List<AdCardModel> list = data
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

  Future<Either<List<ErrorModel>, List<AdCardModel>>> recent({
    String? governorateId,
    int limit = 10,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: HomeEndpoint.recent,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
            params: {
              if (governorateId != null) 'governorate_id': governorateId,
              'limit': limit.toString(),
            },
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as List<dynamic>? ?? [];
              final List<AdCardModel> list = data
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
}