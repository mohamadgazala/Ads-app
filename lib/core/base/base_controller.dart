import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:Ads_app/shared/widget/custom_loader.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:get/get.dart';

class BaseController extends GetxController {
  final rxRequestStatus = RequestStatus.none.obs;
  void setRxRequestStatus(RequestStatus value) =>
      rxRequestStatus.value = value;

  RxList<OperationType> rxOperationTypeList = <OperationType>[].obs;

  void setRxOperationType(OperationType value) =>
      rxOperationTypeList.add(value);

  bool get isLoading =>
      rxRequestStatus.value == RequestStatus.loading &&
      rxOperationTypeList.isEmpty;

  // void checkConnectionOnTime() {
  //   connectivityService.connectivityStatusController.stream.listen((event) {
  //     isOnline.value = event == ConnectivityStatus.ONLINE;
  //   });
  // }

  Future runFutureFunction({required Future function}) async {
    await function;
  }

  Future runFutureFunctionWithLoading({
    required Future function,
    OperationType type = OperationType.none,
  }) async {
    setRxRequestStatus(RequestStatus.loading);
    setRxOperationType(type);

    await function;
    setRxRequestStatus(RequestStatus.sucsess);
    rxOperationTypeList.removeWhere((element) => element == type);
  }

  Future runFutureFunctionWithFullLoading({
    required Future function,
    OperationType? operationType = OperationType.none,
  }) async {
    // checkConnection(
    //   () async {
    customLoader();
    await function;
    BotToast.closeAllLoading();
    //   },
    // );
  }
}
