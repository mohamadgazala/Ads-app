import 'package:Ads_app/data/model/apis/categoriesmodel.dart';
import 'package:Ads_app/data/model/apis/governoratesmodel.dart';
import 'package:Ads_app/data/network/endpoints/lookups_endpoint.dart';
import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';

class LookupsRepository {
  final ApiService apiService;
  LookupsRepository({required this.apiService});

  Future<Either<List<ErrorModel>, List<GovernorateModel>>>
  governorates() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: LookupsEndpoints.governorates,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as List<dynamic>? ?? [];
              final List<GovernorateModel> list = data
                  .map((e) => GovernorateModel.fromJson(e as Map<String, dynamic>))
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

  Future<Either<List<ErrorModel>, List<CategoriesModel>>> categories() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: LookupsEndpoints.categories,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as List<dynamic>? ?? [];
              final List<CategoriesModel> list = data
                  .map((e) => CategoriesModel.fromJson(e as Map<String, dynamic>))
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