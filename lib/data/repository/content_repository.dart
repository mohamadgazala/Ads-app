import 'package:Ads_app/data/model/apis/linksdatamodel.dart';
import 'package:Ads_app/data/network/endpoints/content_endpoints.dart';
import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';


class ContentRepository {
  final ApiService apiService;
  ContentRepository({required this.apiService});

  Future<Either<List<ErrorModel>, LinksDataModel>> links() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: ContentEndpoints.links,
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
              final LinksDataModel model =
                  LinksDataModel.fromJson(data);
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
}
