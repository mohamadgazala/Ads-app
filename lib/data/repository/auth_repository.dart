import 'package:Ads_app/data/model/apis/ForgotPasswordDataModel.dart';
import 'package:Ads_app/data/model/apis/ForgotPasswordRequestModel.dart';
import 'package:Ads_app/data/model/apis/ResetPasswordRequestModel.dart';
import 'package:Ads_app/data/model/apis/SocialDataModel.dart';
import 'package:Ads_app/data/model/apis/SocialRequestModel.dart';
import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/auth_endpoint.dart';

class AuthRepository {
  final ApiService apiService;
  AuthRepository({required this.apiService});

  Future<Either<List<ErrorModel>, ForgotPasswordDataModel>> forgetpassword({
    required ForgotPasswordRequestModel forgotPasswordRequestModel,
  }) async {
    try {
      return apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.forgotPassword,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: forgotPasswordRequestModel.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              final ForgotPasswordDataModel model =
                  ForgotPasswordDataModel.fromJson(data);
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

  Future<Either<List<ErrorModel>, Unit>> resetpassword({
    required ResetPasswordRequestModel resetPasswordRequestModel,
  }) async {
    try {
      return apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.resetPassword,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: resetPasswordRequestModel.toJson(),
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

  Future<Either<List<ErrorModel>, SocialDataModel>> social({
    required SocialRequestModel socialRequestModel,
  }) async {
    try {
      return apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.social,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: socialRequestModel.toJson(),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              final SocialDataModel model = SocialDataModel.fromJson(data);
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
