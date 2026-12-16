import 'package:Ads_app/core/services/feedback_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/enums/request_status.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/error/error_model.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// (قديم) كان اسمه BaseController ومكرر _showError و localizedName بكل كونترولر.
/// (جديد) صار BaseViewModel موحد لكل الشاشات: يدير التحميل، الأخطاء، الترجمة، والـ Pagination.
class BaseViewModel extends GetxController {
  BaseViewModel({required this.feedbackService, required this.languageService});

  /// الخدمات اللي بيحتاجها كل ViewModel (رسائل الخطأ + اللغة). بتوصل من الـ constructor مو من متغيرات عامة.
  final FeedbackService feedbackService;
  final LanguageService languageService;

  final rxRequestStatus = RequestStatus.none.obs;
  final RxList<OperationType> rxOperationTypeList = <OperationType>[].obs;

  void setRxRequestStatus(RequestStatus value) => rxRequestStatus.value = value;

  bool get isLoading =>
      rxRequestStatus.value == RequestStatus.loading &&
      rxOperationTypeList.isEmpty;

  bool isOperationLoading(OperationType type) =>
      rxOperationTypeList.contains(type);

  Future<void> runWithLoading({
    required Future<void> Function() action,
    OperationType type = OperationType.none,
  }) async {
    setRxRequestStatus(RequestStatus.loading);
    rxOperationTypeList.add(type);
    try {
      await action();
      setRxRequestStatus(RequestStatus.success);
    } finally {
      // منشيل نسخة وحدة بس مشان رد قديم ما يخفي لودر طلب أجدد من نفس النوع
      rxOperationTypeList.remove(type);
    }
  }

  Future<void> runWithFullLoading({
    required Future<void> Function() action,
  }) async {
    feedbackService.showFullLoading();
    try {
      await action();
    } finally {
      feedbackService.hideFullLoading();
    }
  }

  // ---- دوال مساعدة موحدة لكل الـ ViewModels ----

  String extractErrorMessage(List<ErrorModel> errors) {
    if (errors.isNotEmpty &&
        errors.first.message != null &&
        errors.first.message!.isNotEmpty) {
      return errors.first.message!;
    }
    return translation('something_went_wrong');
  }

  void showError(List<ErrorModel> errors) {
    feedbackService.showError(extractErrorMessage(errors));
  }

  void showErrorMessage(String message) {
    feedbackService.showError(message);
  }

  void showSuccessMessage(String message) {
    feedbackService.showSuccess(message);
  }

  String localizedName({String? ar, String? en}) {
    return (languageService.isAr ? ar : en) ?? ar ?? en ?? '';
  }

  // ---- Pagination مشترك ----

  int currentPage = 1;
  int pageSize = 10;
  bool hasMore = true;
  bool isFirstPage = true;
  String? searchQuery;
  int _requestVersion = 0;
  bool _isPageLoading = false;

  final ScrollController scrollController = ScrollController();

  void listenToScroll(VoidCallback onReachEnd) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        onReachEnd();
      }
    });
  }

  void resetPagination() {
    currentPage = 1;
    hasMore = true;
    isFirstPage = true;
    _requestVersion++;
    _isPageLoading = false;
  }

  Future<void> loadPaginatedList<T>({
    required RxList<T> targetList,
    required OperationType type,
    required Future<Either<List<ErrorModel>, dynamic>> Function(
      String search,
      int page,
      int pageSize,
    )
    fetcher,
    void Function(List<ErrorModel> errors)? onError,
  }) async {
    if (!hasMore || _isPageLoading) return;
    _isPageLoading = true;

    if (isFirstPage) targetList.clear();

    final int version = _requestVersion;

    await runWithLoading(
      type: type,
      action: () async {
        final result = await fetcher(searchQuery ?? '', currentPage, pageSize);
        // إذا تغيّر البحث أو التصنيف قبل وصول الرد، منتجاهل الرد القديم
        if (version != _requestVersion) return;
        _isPageLoading = false;

        result.fold(
          (errors) {
            if (onError != null) {
              onError(errors);
            } else {
              showError(errors);
            }
          },
          (response) {
            final items = (response.items as List<T>?) ?? <T>[];
            targetList.addAll(items);
            isFirstPage = false;
            currentPage++;
            hasMore = targetList.length < ((response.totalCount as int?) ?? 0);
          },
        );
      },
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
