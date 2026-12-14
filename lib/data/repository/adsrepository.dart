import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/getadsmodel.dart';
import 'package:Ads_app/data/network/endpoints/adsenddpoints.dart';
import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';

class AdsRepository {
  final ApiService apiService;
  AdsRepository({required this.apiService});

  Future<Either<List<ErrorModel>, GetAdsModel>> search({
    String? search,
    String? categoryid,
    String? governorateid,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final params = <String, String>{
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
        'page': page.toString(),
        'page_size': pageSize.toString(),
        // (قديم) 'category_id': categoryid ?? "",
        // (قديم) 'governorate_id': governorateid ?? "",
        // (جديد) إذا ما في قيمة ما منبعت البارامتر أصلاً
        if (categoryid != null) 'category_id': categoryid,
        if (governorateid != null) 'governorate_id': governorateid,
      };

      return await apiService
          .request(
            type: RequestType.get,
            subRoute: AdsEndpoints.ads,
            params: params,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              // (قديم) needAuth: false,
              // (جديد) إذا في توكن منبعته مشان السيرفر يعرف شو محفوظ (is_saved)
              needAuth: NetworkConfig.hasToken,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<Map<String, dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as Map<String, dynamic>;
              return Right(GetAdsModel.fromJson(data));
            } else {
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }

  Future<Either<List<ErrorModel>, List<AdCardModel>>> savedAds() async {
    try {
      return await apiService
          .request(
            type: RequestType.get,
            subRoute: AdsEndpoints.savedAds,
            headers: NetworkConfig.getHeaders(type: RequestType.get),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data as List<dynamic>? ?? [];
              final List<AdCardModel> list = data
                  .map((e) => AdCardModel.fromJson(e as Map<String, dynamic>))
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

  // save = true بيحفظ (POST)، و false بيلغي الحفظ (DELETE)
  Future<Either<List<ErrorModel>, bool>> setSaved({
    required String id,
    required bool save,
  }) async {
    final type = save ? RequestType.post : RequestType.delete;
    try {
      return await apiService
          .request(
            type: type,
            subRoute: AdsEndpoints.save(id),
            headers: NetworkConfig.getHeaders(type: type),
          )
          .then((response) {
            CommonResponse commonResponse = CommonResponse<dynamic>.fromJson(
              response,
            );

            if (commonResponse.getStatus) {
              return const Right(true);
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
