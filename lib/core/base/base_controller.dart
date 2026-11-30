import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/shared/widget/custom_loader.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BaseController extends GetxController {
  final rxRequestStatus = RequestStatus.none.obs;
  void setRxRequestStatus(RequestStatus value) => rxRequestStatus.value = value;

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

  int currentPage = 1;
  int pageSize = 10;
  bool hasMore = true;
  bool isFirst = true;
  String? search;

  final ScrollController scrollController = ScrollController();

  void listenToScroll(VoidCallback end) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent) {
        end();
      }
    });
  }

  void reset() {
    currentPage = 1;
    hasMore = true;
    isFirst = true;
  }

  void getadsList({
    required RxList list,
    required OperationType type,
    required Future<Either<List<ErrorModel>, dynamic>> Function(
      String search,
      int page,
      int pageSize,
    )
    func,
  }) {
    if (!hasMore) return;
    if (!isFirst && rxOperationTypeList.contains(type) && !hasMore) return;

    if (isFirst) list.clear();

    final String? requestSearch = search;

    runFutureFunctionWithLoading(
      type: type,
      function: func(requestSearch ?? "", currentPage, pageSize).then((result) {
        // البحث تغيّر قبل ما يوصل الرد، فهاد رد قديم منتجاهله
        if (requestSearch != search) return;

        result.fold(
          (l) {
            print(l);
          },
          (r) {
            list.addAll(r.items ?? []);
            isFirst = false;
            currentPage++;
            hasMore = list.length < (r.totalCount ?? 0);
          },
        );
      }),
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
