import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/apis/login_data_model.dart';
import 'package:Ads_app/data/model/apis/login_request_model.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/auth_endpoint.dart';

class LoginRepository {
  final ApiService apiService;
  LoginRepository({required this.apiService});

  Future<Either<List<ErrorModel>, LoginDataModel>> login({
    required LoginRequestModel loginRequest,
  }) async {
    try {
      return apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.login,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: loginRequest.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              final LoginDataModel model = LoginDataModel.fromJson(data);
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
