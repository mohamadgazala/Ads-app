import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/get_ads_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/ads_endpoints.dart';
import 'package:dartz/dartz.dart';

class AdsRepository {
  final ApiService apiService;
  AdsRepository({required this.apiService});

  Future<Either<List<ErrorModel>, GetAdsModel>> search({
    String? search,
    String? categoryId,
    String? governorateId,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final params = <String, String>{
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        'page': page.toString(),
        'page_size': pageSize.toString(),
        if (categoryId != null) 'category_id': categoryId,
        if (governorateId != null) 'governorate_id': governorateId,
      };

      final response = await apiService.request(
        type: RequestType.get,
        subRoute: AdsEndpoints.ads,
        params: params,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: NetworkConfig.hasToken,
        ),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(GetAdsModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdCardModel>>> savedAds() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: AdsEndpoints.savedAds,
        headers: NetworkConfig.getHeaders(type: RequestType.get),
      );
      final common = CommonResponse<List<dynamic>>.fromJson(response);
      if (common.getStatus) {
        final data = common.data ?? [];
        final list = data
            .map((e) => AdCardModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return Right(list);
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, bool>> setSaved({
    required String id,
    required bool save,
  }) async {
    final type = save ? RequestType.post : RequestType.delete;
    try {
      final response = await apiService.request(
        type: type,
        subRoute: AdsEndpoints.save(id),
        headers: NetworkConfig.getHeaders(type: type),
      );
      final common = CommonResponse<dynamic>.fromJson(response);
      if (common.getStatus) return const Right(true);
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
