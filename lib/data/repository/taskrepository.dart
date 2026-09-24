import 'package:dartz/dartz.dart';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/model/apis/taskmodel.dart';
import 'package:Ads_app/data/model/common/common_respons.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/todos_endpoints.dart';

class TodoRepository {
  final ApiService _apiService = ApiService();
  late ApiService response;
  Future<Either<List<ErrorModel>, List<TodoModel>>> getTodos() async {
    try {
      return _apiService
          .request(
            type: RequestType.get,
            subRoute: TodosEndpoints.todos,
            headers: NetworkConfig.getHeaders(
              type: RequestType.get,
              needAuth: false,
            ),
          )
          .then((response) {
            CommonResponse commonResponse =
                CommonResponse<List<dynamic>>.fromJson(response);

            if (commonResponse.getStatus) {
              final data = commonResponse.data;

              final List<TodoModel> models = data is List<TodoModel>
                  ? data
                  : (data as List)
                        .map(
                          (e) => TodoModel.fromJson(e as Map<String, dynamic>),
                        )
                        .toList();
              return Right(models);
            } else {
              Map<String, List<ErrorModel>> map = {};
              map[commonResponse.extraCode ?? ''] = commonResponse.getError;
              return Left(commonResponse.getError);
            }
          });
    } catch (e) {
      print(e.toString());
      return Left([ErrorModel(message: e.toString())]);
    }
  }
}
