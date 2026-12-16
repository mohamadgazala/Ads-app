import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/dialog_service.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/category_model.dart';
import 'package:Ads_app/data/models/apis/governorate_model.dart';
import 'package:Ads_app/data/models/apis/stats_model.dart';
import 'package:Ads_app/data/repositories/home_repository.dart';
import 'package:Ads_app/data/repositories/lookups_repository.dart';
import 'package:get/get.dart';

class HomeViewModel extends BaseViewModel {
  HomeViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.homeRepository,
    required this.lookupsRepository,
    required this.navigationService,
    required this.dialogService,
  });

  final HomeRepository homeRepository;
  final LookupsRepository lookupsRepository;
  final NavigationService navigationService;
  final DialogService dialogService;

  final RxList<GovernorateModel> governorateList = <GovernorateModel>[].obs;
  final Rxn<GovernorateModel> selectedGovernorate = Rxn<GovernorateModel>();
  final RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  final Rxn<StatsModel> stats = Rxn<StatsModel>();
  final RxList<AdCardModel> nearbyList = <AdCardModel>[].obs;
  final RxList<AdCardModel> recentList = <AdCardModel>[].obs;

  bool get isGovernorateLoading =>
      isOperationLoading(OperationType.governorates);
  bool get isCategoryLoading => isOperationLoading(OperationType.categories);
  bool get isStatsLoading => isOperationLoading(OperationType.stats);
  bool get isNearbyLoading => isOperationLoading(OperationType.nearbyDeals);
  bool get isRecentLoading => isOperationLoading(OperationType.recentDeals);

  @override
  void onInit() {
    super.onInit();
    loadAll();
  }

  Future<void> loadAll() async {
    await Future.wait([
      getGovernorateList(),
      getCategoryList(),
      getStats(),
    ]);
  }

  Future<void> getGovernorateList() async {
    await runWithLoading(
      type: OperationType.governorates,
      action: () async {
        final result = await lookupsRepository.governorates();
        result.fold(showError, (list) {
          governorateList.assignAll(list);
          if (list.isNotEmpty && selectedGovernorate.value == null) {
            selectedGovernorate.value = list.first;
          }
        });
        await Future.wait([getNearbyList(), getRecentList()]);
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

  Future<void> getStats() async {
    await runWithLoading(
      type: OperationType.stats,
      action: () async {
        final result = await homeRepository.stats();
        result.fold(showError, (data) => stats.value = data);
      },
    );
  }

  Future<void> getNearbyList() async {
    await runWithLoading(
      type: OperationType.nearbyDeals,
      action: () async {
        final result = await homeRepository.nearbyDeals(
          governorateId: selectedGovernorate.value?.id,
        );
        result.fold(showError, nearbyList.assignAll);
      },
    );
  }

  Future<void> getRecentList() async {
    await runWithLoading(
      type: OperationType.recentDeals,
      action: () async {
        final result = await homeRepository.recent(
          governorateId: selectedGovernorate.value?.id,
        );
        result.fold(showError, recentList.assignAll);
      },
    );
  }

  Future<void> openGovernoratePicker() async {
    const allSentinel = '__ALL__';
    final currentId = selectedGovernorate.value?.id;

    final options = <SheetOption<String>>[
      SheetOption<String>(
        value: allSentinel,
        label: translation('general_all'),
        isSelected: currentId == null,
      ),
      ...governorateList.map(
        (g) => SheetOption<String>(
          value: g.id ?? '',
          label: localizedName(ar: g.nameAr, en: g.nameEn),
          isSelected: g.id == currentId,
        ),
      ),
    ];

    final picked = await dialogService.showOptionsSheet<String>(
      title: translation('select_governorate'),
      options: options,
    );
    if (picked == null) return;

    if (picked == allSentinel) {
      selectGovernorate(null);
    } else {
      final matched = governorateList.firstWhereOrNull((g) => g.id == picked);
      selectGovernorate(matched);
    }
  }

  void selectGovernorate(GovernorateModel? governorate) {
    selectedGovernorate.value = governorate;
    getNearbyList();
    getRecentList();
  }

  void openSearch({String? categoryNameEn}) {
    String? categoryId;
    if (categoryNameEn != null) {
      categoryId = categoryList
          .firstWhereOrNull(
            (c) =>
                c.nameEn?.trim().toLowerCase() ==
                categoryNameEn.trim().toLowerCase(),
          )
          ?.id;
    }
    navigationService.pushSearch(initialCategoryId: categoryId);
  }

  void openProfileDetails() => navigationService.pushProfileDetails();
}
