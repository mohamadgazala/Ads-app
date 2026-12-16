import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/links_data_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/content_endpoints.dart';
import 'package:dartz/dartz.dart';

class ContentRepository {
  final ApiService apiService;
  ContentRepository({required this.apiService});

  Future<Either<List<ErrorModel>, LinksDataModel>> links() async {
    try {
      final response = await apiService.request(
        type: RequestType.get,
        subRoute: ContentEndpoints.links,
        headers: NetworkConfig.getHeaders(
          type: RequestType.get,
          needAuth: false,
        ),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(LinksDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
