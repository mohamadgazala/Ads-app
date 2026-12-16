import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/category_model.dart';
import 'package:Ads_app/data/models/apis/governorate_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/lookups_endpoints.dart';
import 'package:dartz/dartz.dart';

class LookupsRepository {
  final ApiService apiService;
  LookupsRepository({required this.apiService});

  Future<Either<List<ErrorModel>, List<GovernorateModel>>>
  governorates() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: LookupsEndpoints.governorates,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: false,
        ),
      );
      final common = CommonResponse<List<dynamic>>.fromJson(response);
      if (common.getStatus) {
        final list = (common.data ?? [])
            .map((e) => GovernorateModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return Right(list);
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<CategoryModel>>> categories() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: LookupsEndpoints.categories,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: false,
        ),
      );
      final common = CommonResponse<List<dynamic>>.fromJson(response);
      if (common.getStatus) {
        final list = (common.data ?? [])
            .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return Right(list);
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
