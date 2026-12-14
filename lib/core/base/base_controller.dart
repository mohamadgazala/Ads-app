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
    // (قديم) rxOperationTypeList.removeWhere((element) => element == type);
    // (جديد) منشيل واحد بس، مشان رد قديم ما يخفي اللودر تبع طلب أجدد من نفس النوع
    rxOperationTypeList.remove(type);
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
  // (جديد) بيزيد مع كل reset (بحث أو كاتيغوري جديد) مشان نعرف الرد القديم
  int requestVersion = 0;
  bool isPageLoading = false;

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
    requestVersion++;
    isPageLoading = false;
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
    void Function(List<ErrorModel> errors)? onError,
  }) {
    if (!hasMore) return;
    // (قديم) if (!isFirst && rxOperationTypeList.contains(type) && !hasMore) return;
    // (جديد) طول ما في صفحة عم تنجاب ما منطلب مرة تانية (كانت تتكرر الإعلانات مع السكرول)
    if (isPageLoading) return;
    isPageLoading = true;

    if (isFirst) list.clear();

    // (قديم) final String? requestSearch = search;
    final int version = requestVersion;

    runFutureFunctionWithLoading(
      type: type,
      function: func(search ?? "", currentPage, pageSize).then((result) {
        // (قديم) if (requestSearch != search) return;
        // البحث أو الكاتيغوري تغيّر قبل ما يوصل الرد، فهاد رد قديم منتجاهله
        if (version != requestVersion) return;
        isPageLoading = false;

        result.fold(
          (l) {
            print(l);
            onError?.call(l);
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
