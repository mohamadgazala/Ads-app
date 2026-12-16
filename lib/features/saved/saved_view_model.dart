import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/session_service.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/category_model.dart';
import 'package:Ads_app/data/repositories/ads_repository.dart';
import 'package:Ads_app/data/repositories/lookups_repository.dart';
import 'package:get/get.dart';

class SavedViewModel extends BaseViewModel {
  SavedViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.adsRepository,
    required this.lookupsRepository,
    required this.sessionService,
  });

  final AdsRepository adsRepository;
  final LookupsRepository lookupsRepository;
  final SessionService sessionService;

  final RxList<AdCardModel> savedList = <AdCardModel>[].obs;
  final RxList<CategoryModel> categoryList = <CategoryModel>[].obs;
  final RxnString selectedCategoryId = RxnString();
  final RxBool savedFailed = false.obs;

  // حالة الحفظ المشتركة بين كل الشاشات (بحث + محفوظات + هوم)
  final RxMap<String, bool> savedState = <String, bool>{}.obs;
  final Set<String> _pending = <String>{};

  bool get isSavedLoading => isOperationLoading(OperationType.saved);

  @override
  void onInit() {
    super.onInit();
    // لما المستخدم يطلع من حسابه نفرّغ المحفوظات (الـ ViewModel هاد permanent وما بيتدمّر لحاله)
    sessionService.onClear(clear);
  }

  void clear() {
    savedList.clear();
    savedState.clear();
    selectedCategoryId.value = null;
    savedFailed.value = false;
    _pending.clear();
  }

  bool isSaved(AdCardModel ad) => savedState[ad.id] ?? ad.isSaved ?? false;

  // السيرفر ما بيفلتر المحفوظات بالتصنيف، فمنفلترها محلياً
  List<AdCardModel> get visibleList {
    final selectedId = selectedCategoryId.value;
    final category = categoryList.firstWhereOrNull((c) => c.id == selectedId);
    return savedList.where((ad) {
      if (!isSaved(ad)) return false;
      if (category == null) return true;
      return ad.categoryName == category.nameAr ||
          ad.categoryName == category.nameEn;
    }).toList();
  }

  void selectCategory(String? id) => selectedCategoryId.value = id;

  void loadScreen() {
    if (categoryList.isEmpty) getCategoryList();
    getSavedList();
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

  Future<void> getSavedList() async {
    if (isSavedLoading) return;
    savedFailed.value = false;
    await runWithLoading(
      type: OperationType.saved,
      action: () async {
        final result = await adsRepository.savedAds();
        result.fold(
          (errors) {
            savedFailed.value = true;
            showError(errors);
          },
          (ads) {
            final ids = ads.map((ad) => ad.id).whereType<String>().toSet();
            for (final id in {...savedState.keys, ...ids}) {
              if (!_pending.contains(id)) savedState[id] = ids.contains(id);
            }
            savedList.assignAll(ads);
          },
        );
      },
    );
  }

  Future<void> toggleSave(AdCardModel ad) async {
    final id = ad.id;
    if (id == null || _pending.contains(id)) return;
    _pending.add(id);

    // تحديث فوري للواجهة (Optimistic UI)، وإذا فشل الطلب منرجعه
    final oldValue = isSaved(ad);
    savedState[id] = !oldValue;

    final result = await adsRepository.setSaved(id: id, save: !oldValue);
    result.fold((errors) {
      savedState[id] = oldValue;
      showError(errors);
    }, (_) {});

    _pending.remove(id);
  }
}
