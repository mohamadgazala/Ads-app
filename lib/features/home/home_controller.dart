import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/categoriesmodel.dart';
import 'package:Ads_app/data/model/apis/governoratesmodel.dart';
import 'package:Ads_app/data/model/apis/statsmodel.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/home_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:get/get.dart';

class HomeController extends BaseController {
  HomeController({
    required this.homeRepository,
    required this.lookupsRepository,
  });

  final HomeRepository homeRepository;
  final LookupsRepository lookupsRepository;

  RxList<GovernorateModel> governorateList = <GovernorateModel>[].obs;
  Rxn<GovernorateModel> selectedGovernorate = Rxn<GovernorateModel>();
  RxList<CategoriesModel> categoryList = <CategoriesModel>[].obs;
  Rxn<StatsModel> stats = Rxn<StatsModel>();
  RxList<AdCardModel> nearbyList = <AdCardModel>[].obs;
  RxList<AdCardModel> recentList = <AdCardModel>[].obs;

  bool get isGovernorateLoading =>
      rxOperationTypeList.contains(OperationType.governorates);
  bool get isCategoryLoading =>
      rxOperationTypeList.contains(OperationType.categories);
  bool get isStatsLoading => rxOperationTypeList.contains(OperationType.stats);
  bool get isNearbyLoading =>
      rxOperationTypeList.contains(OperationType.nearbyDeals);
  bool get isRecentLoading =>
      rxOperationTypeList.contains(OperationType.recentDeals);

  @override
  void onInit() {
    getGovernorateList();
    getCategoryList();
    getStats();
    super.onInit();
  }

<<<<<<< HEAD
  CategoriesModel? categoryByName(String nameEn) => categoryList
      .firstWhereOrNull((c) => c.nameEn?.trim().toLowerCase() == nameEn);
=======
  // CategoriesModel? categoryByName(String nameEn) => categoryList
  //     .firstWhereOrNull((c) => c.nameEn?.trim().toLowerCase() == nameEn);
>>>>>>> add-refresh-token-and-fix-some-think-in-home-and-forget

  String localizedName({String? ar, String? en}) {
    final isArabic = Get.locale?.languageCode == 'ar';
    return (isArabic ? ar : en) ?? ar ?? en ?? '';
  }

  void getGovernorateList() {
    runFutureFunctionWithLoading(
      type: OperationType.governorates,
      function: lookupsRepository.governorates().then((result) {
        result.fold(_showError, (r) {
          governorateList.assignAll(r);
          if (r.isNotEmpty) selectedGovernorate.value = r.first;
        });
        getNearbyList();
        getRecentList();
      }),
    );
  }

  void getCategoryList() {
    runFutureFunctionWithLoading(
      type: OperationType.categories,
      function: lookupsRepository.categories().then((result) {
        result.fold(_showError, (r) => categoryList.assignAll(r));
      }),
    );
  }

  void getStats() {
    runFutureFunctionWithLoading(
      type: OperationType.stats,
      function: homeRepository.stats().then((result) {
        result.fold(_showError, (r) => stats.value = r);
      }),
    );
  }

  void getNearbyList() {
    runFutureFunctionWithLoading(
      type: OperationType.nearbyDeals,
      function: homeRepository
          .nearbyDeals(governorateId: selectedGovernorate.value?.id)
          .then((result) {
            result.fold(_showError, (r) => nearbyList.assignAll(r));
          }),
    );
  }

  void getRecentList() {
    runFutureFunctionWithLoading(
      type: OperationType.recentDeals,
      function: homeRepository
          .recent(governorateId: selectedGovernorate.value?.id)
          .then((result) {
            result.fold(_showError, (r) => recentList.assignAll(r));
          }),
    );
  }

  void selectGovernorate(GovernorateModel governorate) {
    selectedGovernorate.value = governorate;
    getNearbyList();
    getRecentList();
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
}
