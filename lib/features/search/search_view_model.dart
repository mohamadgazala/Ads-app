import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/category_model.dart';
import 'package:Ads_app/data/repositories/ads_repository.dart';
import 'package:Ads_app/data/repositories/lookups_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchViewModel extends BaseViewModel {
  SearchViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.adsRepository,
    required this.lookupsRepository,
  });

  final AdsRepository adsRepository;
  final LookupsRepository lookupsRepository;

  late final TextEditingController searchFieldController;

  final RxList<AdCardModel> adsList = <AdCardModel>[].obs;
  final RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  final RxString searchText = ''.obs;
  final RxnString selectedCategoryId = RxnString();
  final RxBool adsFailed = false.obs;

  bool get isAdsLoading => isOperationLoading(OperationType.ads);

  @override
  void onInit() {
    super.onInit();
    searchFieldController = TextEditingController();
    getCategoryList();
    listenToScroll(getAds);

    debounce(searchText, (_) {
      searchQuery = searchText.value;
      resetPagination();
      getAds();
    }, time: const Duration(milliseconds: 500));
  }

  void applyInitialCategory(String? categoryId) {
    selectedCategoryId.value = categoryId;
    resetPagination();
    getAds();
  }

  void selectCategory(String? id) {
    if (selectedCategoryId.value == id) return;
    selectedCategoryId.value = id;
    resetPagination();
    getAds();
  }

  Future<void> getAds() async {
    adsFailed.value = false;
    await loadPaginatedList<AdCardModel>(
      targetList: adsList,
      type: OperationType.ads,
      fetcher: (text, page, size) => adsRepository.search(
        search: text,
        categoryId: selectedCategoryId.value,
        page: page,
        pageSize: size,
      ),
      onError: (errors) {
        adsFailed.value = true;
        showError(errors);
      },
    );
  }

  Future<void> getCategoryList() async {
    await runWithLoading(
      type: OperationType.categories,
      action: () async {
        final result = await lookupsRepository.categories();
        result.fold(showError, categoryList.assignAll);
      },
    );
  }

  @override
  void onClose() {
    searchFieldController.dispose();
    super.onClose();
  }
}
