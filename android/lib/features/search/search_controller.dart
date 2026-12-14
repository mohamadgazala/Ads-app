import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/categoriesmodel.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/adsrepository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchController extends BaseController {
  SearchController({
    required this.adsRepository,
    required this.lookupsRepository,
  });

  final AdsRepository adsRepository;
  final LookupsRepository lookupsRepository;
  late TextEditingController searchfildcontroller;
  RxList<AdCardModel> adsList = <AdCardModel>[].obs;
  RxList<CategoriesModel> categoryList = <CategoriesModel>[].obs;
  final RxString searchText = ''.obs;
  // null يعني "الكل"
  final RxnString selectedCategoryId = RxnString();
  final RxBool adsFailed = false.obs;

  @override
  void onInit() {
    super.onInit();
    searchfildcontroller = TextEditingController();
    getCategoryList();
    listenToScroll(getAds);

    debounce(searchText, (_) {
      search = searchText.value;
      reset();
      getAds();
    }, time: const Duration(milliseconds: 500));
    getAds();
  }

  bool get adsloding => rxOperationTypeList.contains(OperationType.ads);
  void onSearchChanged() {
    // search = searchfildcontroller.text;
    reset();
    getAds();
  }

  void selectCategory(String? id) {
    if (selectedCategoryId.value == id) return;
    selectedCategoryId.value = id;
    reset();
    getAds();
  }

  void getAds() {
    adsFailed.value = false;
    getadsList(
      list: adsList,
      type: OperationType.ads,
      func: (text, page, size) => adsRepository.search(
        // (قديم) search: searchfildcontroller.text,
        search: text,
        categoryid: selectedCategoryId.value,
        page: page,
        pageSize: size,
      ),
      onError: (errors) {
        adsFailed.value = true;
        _showError(errors);
      },
    );
  }

  String localizedName({String? ar, String? en}) {
    final isArabic = Get.locale?.languageCode == 'ar';
    return (isArabic ? ar : en) ?? ar ?? en ?? '';
  }

  void getCategoryList() {
    runFutureFunctionWithLoading(
      type: OperationType.categories,
      function: lookupsRepository.categories().then((result) {
        result.fold(_showError, (r) => categoryList.assignAll(r));
      }),
    );
  }

  void _showError(List<ErrorModel> errors) {
    if (Get.isSnackbarOpen) return;
    Get.snackbar(
      translation('error_title'),
      errors.isNotEmpty
          ? errors.first.message ?? translation('something_went_wrong')
          : translation('something_went_wrong'),
    );
  }

  @override
  void onClose() {
    searchfildcontroller.dispose();
    super.onClose();
  }
}
