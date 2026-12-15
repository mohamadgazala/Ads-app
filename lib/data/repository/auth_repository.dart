import 'package:Ads_app/data/model/apis/ForgotPasswordDataModel.dart';
import 'package:Ads_app/data/model/apis/login_data_model.dart';
import 'package:Ads_app/data/model/apis/login_request_model.dart';
import 'package:Ads_app/data/model/apis/refreshmodel.dart';
import 'package:Ads_app/data/model/apis/register_data_model.dart';
import 'package:Ads_app/data/model/apis/register_request_model.dart';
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

  Future<Either<List<ErrorModel>, LoginDataModel>> login({
    required LoginRequestModel loginRequest,
  }) async {
    try {
      // (قديم) return apiService
      // ليش علقته: بدون await الـ catch ما بيمسك أخطاء الشبكة (انقطاع نت، JSON خربان)، لأن الـ Future
      // بيرجع قبل ما يخلص ويضل الخطأ برا الـ try، فالكونترولر كان يضل على loading للأبد.
      return await apiService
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

  Future<Either<List<ErrorModel>, RegisterDataModel>> register({
    required RegisterRequestModel registerRequest,
  }) async {
    try {
      return await apiService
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

  Future<Either<List<ErrorModel>, ForgotPasswordDataModel>> forgetpassword({
    required ForgotPasswordRequestModel forgotPasswordRequestModel,
  }) async {
    try {
      return await apiService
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
      return await apiService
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
      return await apiService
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

  Future<Either<List<ErrorModel>, LoginDataModel>> refresh({
    required RefreshModel refreshModel,
  }) async {
    try {
      return await apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.refresh,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: false,
            ),
            body: refreshModel.toJson(),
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

  // (جديد) تسجيل الخروج من السيرفر
  Future<Either<List<ErrorModel>, Unit>> logout() async {
    try {
      return await apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.logout,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: true,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<dynamic>.fromJson(response);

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

  // (جديد) حذف الحساب بشكل نهائي من السيرفر
  Future<Either<List<ErrorModel>, Unit>> deleteAccount() async {
    try {
      return await apiService
          .request(
            type: RequestType.post,
            subRoute: AuthEndpoints.deleteAccount,
            headers: NetworkConfig.getHeaders(
              type: RequestType.post,
              needAuth: true,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<dynamic>.fromJson(response);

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
}
