import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/apis/register_data_model.dart';
import 'package:Ads_app/data/model/apis/register_request_model.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/auth_endpoint.dart';

class RegisterRepository {
  RegisterRepository({required this.apiService});
  final ApiService apiService;

  Future<Either<List<ErrorModel>, RegisterDataModel>> register({
    required RegisterRequestModel registerRequest,
  }) async {
    try {
      return apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.register,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: registerRequest.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              final RegisterDataModel model = RegisterDataModel.fromJson(data);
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
