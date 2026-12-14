import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/categoriesmodel.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/adsrepository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:get/get.dart';

class SavedController extends BaseController {
  SavedController({
    required this.adsRepository,
    required this.lookupsRepository,
  });

  final AdsRepository adsRepository;
  final LookupsRepository lookupsRepository;

  RxList<AdCardModel> savedList = <AdCardModel>[].obs;
  RxList<CategoriesModel> categoryList = <CategoriesModel>[].obs;
  final RxnString selectedCategoryId = RxnString();
  final RxBool savedFailed = false.obs;

  // حالة الحفظ لكل إعلان تغيّر، وكل الشاشات بتقرأ من هون
  final RxMap<String, bool> savedState = <String, bool>{}.obs;
  // إعلانات طلبها لسا ما رجع
  final Set<String> _pending = <String>{};

  bool get isSavedLoading => rxOperationTypeList.contains(OperationType.saved);

  bool isSaved(AdCardModel ad) => savedState[ad.id] ?? ad.isSaved ?? false;

  // السيرفر ما بيفلتر المحفوظات، فمنفلترها هون حسب اسم الكاتيغوري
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

  String localizedName({String? ar, String? en}) {
    final isArabic = Get.locale?.languageCode == 'ar';
    return (isArabic ? ar : en) ?? ar ?? en ?? '';
  }

  void selectCategory(String? id) => selectedCategoryId.value = id;

  void loadScreen() {
    if (categoryList.isEmpty) getCategoryList();
    getSavedList();
  }

  void getCategoryList() {
    runFutureFunctionWithLoading(
      type: OperationType.categories,
      function: lookupsRepository.categories().then((result) {
        result.fold(_showError, (r) => categoryList.assignAll(r));
      }),
    );
  }

  void getSavedList() {
    if (isSavedLoading) return;
    savedFailed.value = false;
    runFutureFunctionWithLoading(
      type: OperationType.saved,
      function: adsRepository.savedAds().then((result) {
        result.fold(
          (errors) {
            savedFailed.value = true;
            _showError(errors);
          },
          (ads) {
            final ids = ads.map((ad) => ad.id).whereType<String>().toSet();
            for (final id in {...savedState.keys, ...ids}) {
              if (!_pending.contains(id)) savedState[id] = ids.contains(id);
            }
            savedList.assignAll(ads);
          },
        );
      }),
    );
  }

  Future<void> toggleSave(AdCardModel ad) async {
    final id = ad.id;
    if (id == null || _pending.contains(id)) return;
    _pending.add(id);

    // منغيّر الأيقونة فوراً، وإذا فشل الطلب منرجعها
    final oldValue = isSaved(ad);
    savedState[id] = !oldValue;

    final result = await adsRepository.setSaved(id: id, save: !oldValue);
    result.fold((errors) {
      savedState[id] = oldValue;
      _showError(errors);
    }, (_) {});
    _pending.remove(id);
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
