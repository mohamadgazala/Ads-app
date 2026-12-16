import 'package:Ads_app/core/enums/request_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/models/apis/forgot_password_data_model.dart';
import 'package:Ads_app/data/models/apis/forgot_password_request_model.dart';
import 'package:Ads_app/data/models/apis/login_data_model.dart';
import 'package:Ads_app/data/models/apis/login_request_model.dart';
import 'package:Ads_app/data/models/apis/refresh_model.dart';
import 'package:Ads_app/data/models/apis/register_data_model.dart';
import 'package:Ads_app/data/models/apis/register_request_model.dart';
import 'package:Ads_app/data/models/apis/reset_password_request_model.dart';
import 'package:Ads_app/data/models/apis/social_data_model.dart';
import 'package:Ads_app/data/models/apis/social_request_model.dart';
import 'package:Ads_app/data/models/common/common_response.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_config.dart';
import 'package:Ads_app/data/network/endpoints/auth_endpoints.dart';
import 'package:dartz/dartz.dart';

class AuthRepository {
  final ApiService apiService;
  AuthRepository({required this.apiService});

  Future<Either<List<ErrorModel>, LoginDataModel>> login({
    required LoginRequestModel loginRequest,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.login,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: loginRequest.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(LoginDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, RegisterDataModel>> register({
    required RegisterRequestModel registerRequest,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.register,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: registerRequest.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(RegisterDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, ForgotPasswordDataModel>> forgotPassword({
    required ForgotPasswordRequestModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.forgotPassword,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(ForgotPasswordDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> resetPassword({
    required ResetPasswordRequestModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.resetPassword,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<dynamic>.fromJson(response);
      if (common.getStatus) return const Right(unit);
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, SocialDataModel>> social({
    required SocialRequestModel request,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.social,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: request.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(SocialDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, LoginDataModel>> refresh({
    required RefreshModel refreshModel,
  }) async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.refresh,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: false,
        ),
        body: refreshModel.toJson(),
      );
      final common = CommonResponse<Map<String, dynamic>>.fromJson(response);
      if (common.getStatus && common.data != null) {
        return Right(LoginDataModel.fromJson(common.data!));
      }
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> logout() async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.logout,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: true,
        ),
      );
      final common = CommonResponse<dynamic>.fromJson(response);
      if (common.getStatus) return const Right(unit);
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> deleteAccount() async {
    try {
      final response = await apiService.request(
        type: RequestType.post,
        subRoute: AuthEndpoints.deleteAccount,
        headers: NetworkConfig.getHeaders(
          type: RequestType.post,
          needAuth: true,
        ),
      );
      final common = CommonResponse<dynamic>.fromJson(response);
      if (common.getStatus) return const Right(unit);
      return Left(common.getError);
    } catch (e) {
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
