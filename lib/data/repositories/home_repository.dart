import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/stats_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/home_endpoints.dart';
import 'package:dartz/dartz.dart';

class HomeRepository {
  final ApiService apiService;
  HomeRepository({required this.apiService});

  Future<Either<List<ErrorModel>, StatsModel>> stats() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: HomeEndpoints.stats,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: false,
        ),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(StatsModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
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
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: HomeEndpoints.nearbyDeals,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: NetworkConfig.hasToken,
        ),
        params: {
          if (governorateId != null) 'governorate_id': governorateId,
          if (lat != null) 'lat': lat.toString(),
          if (lng != null) 'lng': lng.toString(),
          'limit': limit.toString(),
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

  Future<Either<List<ErrorModel>, List<AdCardModel>>> recent({
    String? governorateId,
    int limit = 10,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: HomeEndpoints.recent,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: NetworkConfig.hasToken,
        ),
        params: {
          if (governorateId != null) 'governorate_id': governorateId,
          'limit': limit.toString(),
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
}
