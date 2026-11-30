import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/services/ad_upload_service.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/apis/ad_attribute_model.dart';
import 'package:Ads_app/data/model/apis/ad_details_model.dart';
import 'package:Ads_app/data/model/apis/create_ad_request_model.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/add_ad_endpoints.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class AddAdRepository {
  AddAdRepository({required this.apiService, required this.uploadService});
  final ApiService apiService;
  final AdUploadService uploadService;

  // نفس تغليف الردود الموجود بالمشروع، حتى تضل الأخطاء موحّدة.
  Future<Either<List<ErrorModel>, dynamic>> _request({
    required String route,
    RequestType type = RequestType.get,
    Map<String, dynamic>? body,
    bool needAuth = true,
  }) async {
    try {
      return await apiService
          .request(
            type: type,
            subRoute: route,
            body: body,
            headers: NetworkConfig.getHeaders(type: type, needAuth: needAuth),
          )
          .timeout(const Duration(seconds: 45))
          .then((response) {
            final common = CommonResponse<dynamic>.fromJson(response);
            if (common.getStatus) return Right(common.data);
            return Left(common.getError);
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdAttributeModel>>> attributes(
    String categoryId,
  ) async {
    try {
      final result = await _request(
        route: AddAdEndpoints.attributes(categoryId),
        needAuth: false,
      );
      return result.map(
        (data) =>
            (data as List)
                .map(
                  (e) => AdAttributeModel.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
      );
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdSubcategoryModel>>> subcategories(
    String categoryId,
  ) async {
    try {
      final result = await _request(
        route: AddAdEndpoints.subcategories(categoryId),
        needAuth: false,
      );
      return result.map(
        (data) =>
            (data as List)
                .map(
                  (e) => AdSubcategoryModel.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
      );
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, CreateAdDataModel>> create(
    CreateAdRequestModel model,
  ) async {
    try {
      final result = await _request(
        route: AddAdEndpoints.ads,
        type: RequestType.post,
        body: model.toJson(),
      );
      return result.map(
        (data) => CreateAdDataModel.fromJson(data as Map<String, dynamic>),
      );
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> update(
    String id,
    CreateAdRequestModel model,
  ) async {
    final result = await _request(
      route: AddAdEndpoints.details(id),
      type: RequestType.patch,
      body: model.toUpdateJson(),
    );
    return result.map((data) => unit);
  }

  Future<Either<List<ErrorModel>, AdDetailsModel>> details(String id) async {
    try {
      final result = await _request(route: AddAdEndpoints.details(id));
      return result.map(
        (data) => AdDetailsModel.fromJson(data as Map<String, dynamic>),
      );
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, UserModel>> profile() async {
    try {
      final result = await _request(route: AddAdEndpoints.profile);
      return result.map(
        (data) => UserModel.fromJson(data['user'] as Map<String, dynamic>),
      );
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdImageModel>>> upload(
    String id,
    List<XFile> files,
    int primaryIndex,
  ) async {
    try {
      return await uploadService
          .upload(adId: id, files: files, primaryIndex: primaryIndex)
          .then((response) {
            final common = CommonResponse<List<dynamic>>.fromJson(response);
            if (!common.getStatus) return Left(common.getError);
            final data = common.data;
            if (data == null)
              throw FormatException(translation('ad_missing_upload_data'));
            return Right(
              data
                  .map((e) => AdImageModel.fromJson(e as Map<String, dynamic>))
                  .toList(),
            );
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, Unit>> deleteImage(
    String id,
    String imageId,
  ) async {
    final result = await _request(
      route: AddAdEndpoints.image(id, imageId),
      type: RequestType.delete,
    );
    return result.map((data) => unit);
  }
}
