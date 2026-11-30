import 'dart:convert';
import 'package:dartz/dartz.dart' show Left;
import 'package:Ads_app/core/constants/network_constants.dart';
import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/enums/request_status_enum.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/services/location_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/core/translation/Languages/ar_language.dart';
import 'package:Ads_app/data/model/apis/ad_attribute_model.dart';
import 'package:Ads_app/data/model/apis/ad_details_model.dart';
import 'package:Ads_app/data/model/apis/categoriesmodel.dart';
import 'package:Ads_app/data/model/apis/create_ad_request_model.dart';
import 'package:Ads_app/data/model/apis/governoratesmodel.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/add_ad_repository.dart';
import 'package:Ads_app/data/repository/lookups_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AddAdController extends BaseController {
  AddAdController({
    required this.repository,
    required this.lookupsRepository,
    required this.storage,
    required this.picker,
    required this.locationService,
  });

  final AddAdRepository repository;
  final LookupsRepository lookupsRepository;
  final LocalStorageService storage;
  final ImagePicker picker;
  final LocationService locationService;

  final detailsFormKey = GlobalKey<FormState>();
  final contactFormKey = GlobalKey<FormState>();
  final title = TextEditingController();
  final description = TextEditingController();
  final price = TextEditingController();
  final contactName = TextEditingController();
  final contactPhone = TextEditingController();
  final locationText = TextEditingController();
  final streetBuilding = TextEditingController();
  final Map<String, TextEditingController> attributeText = {};
  final Map<String, String> arabicLabels = ARLanguage.map;

  RxInt step = 0.obs;
  RxList<GovernorateModel> governorates = <GovernorateModel>[].obs;
  RxList<CategoriesModel> categories = <CategoriesModel>[].obs;
  RxList<AdAttributeModel> attributes = <AdAttributeModel>[].obs;
  RxList<AdSubcategoryModel> subcategories = <AdSubcategoryModel>[].obs;
  Rxn<GovernorateModel> governorate = Rxn<GovernorateModel>();
  Rxn<CategoriesModel> category = Rxn<CategoriesModel>();
  Rxn<AdSubcategoryModel> subcategory = Rxn<AdSubcategoryModel>();
  RxMap<String, String> attributeValues = <String, String>{}.obs;
  RxList<XFile> photos = <XFile>[].obs;
  RxList<AdImageModel> uploadedPhotos = <AdImageModel>[].obs;
  RxInt primaryIndex = 0.obs;
  Rxn<LatLng> location = Rxn<LatLng>();
  Rxn<AdDetailsModel> details = Rxn<AdDetailsModel>();
  RxBool isSending = false.obs;
  RxBool isPicking = false.obs;
  RxBool isLocating = false.obs;
  RxBool showResult = false.obs;
  RxBool lookupError = false.obs;
  RxBool fieldsError = false.obs;
  RxBool imagesNeedReview = false.obs;
  RxBool retryMayDuplicate = false.obs;
  RxBool existingAdError = false.obs;
  String? createdId;
  String? shareSlug;
  String currency = 'USD';
  int _categoryRequest = 0;

  bool get isLookupLoading =>
      rxOperationTypeList.contains(OperationType.governorates) ||
      rxOperationTypeList.contains(OperationType.categories);
  bool get isFieldsLoading =>
      rxOperationTypeList.contains(OperationType.adAttributes);
  bool get isEditing => createdId != null;
  int get photoCount => photos.length + uploadedPhotos.length;
  AdImageModel? get primaryPhoto {
    if (uploadedPhotos.isEmpty) return null;
    return uploadedPhotos.firstWhereOrNull(
          (image) => image.isPrimary == true,
        ) ??
        uploadedPhotos.first;
  }

  String get priceLabel =>
      currency == 'USD'
          ? translation('ad_price_usd')
          : '${translation('ad_price')} ($currency)';

  @override
  void onInit() {
    loadLookups();
    _fillContact();
    super.onInit();
  }

  String localizedName({String? ar, String? en}) {
    final name = Get.locale?.languageCode == 'ar' ? ar : en;
    if (name != null && name.trim().isNotEmpty) return name;
    if (ar != null && ar.trim().isNotEmpty) return ar;
    return en ?? '';
  }

  String attributeLabel(AdAttributeModel field) {
    final key = 'ad_attr_${field.key}';
    final text = translation(key);
    if (text != key) return text;
    return field.labelAr ?? field.key ?? '';
  }

  String optionLabel(String value) {
    const keys = [
      'ad_automatic',
      'ad_manual',
      'ad_petrol',
      'ad_diesel',
      'ad_new',
      'ad_used',
      'ad_monthly',
      'ad_yearly',
      'ad_full_time',
      'ad_part_time',
      'ad_remote',
      'ad_no_experience',
      'ad_sunroof',
      'ad_leather',
      'ad_rear_camera',
      'ad_sensors',
      'ad_display',
      'ad_heated_seats',
    ];
    for (final key in keys) {
      if (arabicLabels[key] == value) return translation(key);
    }
    // قيمة السيرفر الأصلية بتضل نفسها، الترجمة للعرض بس.
    return value;
  }

  String unitLabel(AdAttributeModel field) {
    if (field.key == 'mileage') return translation('ad_km');
    if (field.key == 'area') return translation('ad_square_meter');
    return field.unit ?? '';
  }

  String specLabel(String? key, String? label) {
    final translated = translation('ad_attr_$key');
    return translated == 'ad_attr_$key' ? label ?? key ?? '' : translated;
  }

  String specValue(String value) {
    if (value == 'true') return translation('general_yes');
    if (value == 'false') return translation('general_no');
    try {
      final decoded = jsonDecode(value);
      if (decoded is List) {
        return decoded.map((value) => optionLabel(value.toString())).join('، ');
      }
    } catch (_) {
      // مو كل قيمة من السيرفر قائمة، النص العادي منعرضه مثل ما هو.
    }
    return optionLabel(value);
  }

  String subcategoryName(AdSubcategoryModel item) {
    const keys = [
      'ad_job_accounting',
      'ad_job_sales',
      'ad_job_marketing',
      'ad_job_it',
      'ad_job_engineering',
      'ad_job_health',
      'ad_job_education',
      'ad_job_hospitality',
      'ad_job_drivers',
      'ad_job_trades',
    ];
    for (final key in keys) {
      if (arabicLabels[key] == item.nameAr) return translation(key);
    }
    return localizedName(ar: item.nameAr, en: item.nameEn);
  }

  String get shareUrl {
    final base = Uri.https(
      repository.apiService.baseUrl,
      NetworkConstants.getFullSubRoute('ads/share'),
    );
    return base
        .replace(pathSegments: [...base.pathSegments, shareSlug ?? ''])
        .toString();
  }

  void loadLookups() {
    if (isLookupLoading) return;
    lookupError.value = false;
    runFutureFunctionWithLoading(
      type: OperationType.governorates,
      function: lookupsRepository
          .governorates()
          .timeout(
            const Duration(seconds: 30),
            onTimeout:
                () => Left([
                  ErrorModel(message: translation('something_went_wrong')),
                ]),
          )
          .then((result) {
            if (isClosed) return;
            result.fold((errors) {
              lookupError.value = true;
              showError(errors);
            }, (data) => governorates.assignAll(data));
          }),
    );
    runFutureFunctionWithLoading(
      type: OperationType.categories,
      function: lookupsRepository
          .categories()
          .timeout(
            const Duration(seconds: 30),
            onTimeout:
                () => Left([
                  ErrorModel(message: translation('something_went_wrong')),
                ]),
          )
          .then((result) {
            if (isClosed) return;
            result.fold((errors) {
              lookupError.value = true;
              showError(errors);
            }, (data) => categories.assignAll(data));
          }),
    );
  }

  Future<void> _fillContact() async {
    if (storage.getAccessToken().isEmpty) return;
    final result = await repository.profile();
    if (isClosed) return;
    result.fold((errors) => print(errors), (user) {
      // ما منستبدل شي كتبه المستخدم وهو ناطر الرد.
      if (contactName.text.isEmpty) contactName.text = user.fullName ?? '';
      if (contactPhone.text.isEmpty) contactPhone.text = user.phone ?? '';
    });
  }

  Future<void> selectCategory(CategoriesModel value) async {
    if (isEditing ||
        isFieldsLoading ||
        category.value?.id == value.id ||
        value.id == null)
      return;
    category.value = value;
    subcategory.value = null;
    await loadCategoryFields();
  }

  Future<void> loadCategoryFields() async {
    if (isFieldsLoading) return;
    final id = category.value?.id;
    if (id == null) return;
    final request = ++_categoryRequest;
    // لما تتغير الفئة ما لازم تنبعت مواصفات الفئة القديمة.
    for (final text in attributeText.values) {
      text.dispose();
    }
    attributeText.clear();
    attributeValues.clear();
    subcategory.value = null;
    attributes.clear();
    subcategories.clear();
    fieldsError.value = false;
    await runFutureFunctionWithLoading(
      type: OperationType.adAttributes,
      function: Future.wait([
        repository.attributes(id).then((result) {
          if (isClosed || request != _categoryRequest) return;
          result.fold(
            (errors) {
              fieldsError.value = true;
              showError(errors);
            },
            (data) {
              for (final field in data) {
                final key = field.key;
                if (key == null) continue;
                if (field.inputType == 'text' || field.inputType == 'number') {
                  attributeText[key] = TextEditingController();
                }
              }
              attributes.assignAll(data);
            },
          );
        }),
        repository.subcategories(id).then((result) {
          if (isClosed || request != _categoryRequest) return;
          result.fold((errors) {
            fieldsError.value = true;
            showError(errors);
          }, (data) => subcategories.assignAll(data));
        }),
      ]),
    );
  }

  String? requiredText(String? value) {
    if (value == null || value.trim().isEmpty)
      return translation('general_field_required');
    return null;
  }

  double? number(String value) {
    var text = value.trim().replaceAll('٫', '.').replaceAll(',', '.');
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    const persian = '۰۱۲۳۴۵۶۷۸۹';
    for (var i = 0; i < 10; i++) {
      text = text.replaceAll(arabic[i], '$i').replaceAll(persian[i], '$i');
    }
    final parsed = double.tryParse(text);
    if (parsed == null || !parsed.isFinite) return null;
    return parsed;
  }

  String? numberValidator(String? value, {bool required = true}) {
    if (value == null || value.trim().isEmpty) {
      return required ? translation('general_field_required') : null;
    }
    final parsed = number(value);
    if (parsed == null || parsed < 0) return translation('ad_invalid_number');
    return null;
  }

  List<String> selectedOptions(String key) {
    final value = attributeValues[key];
    if (value == null) return [];
    try {
      return (jsonDecode(value) as List).map((e) => e.toString()).toList();
    } catch (_) {
      return [];
    }
  }

  bool nextStep() {
    if (isSending.value || isPicking.value) return false;
    if (step.value == 0 && governorate.value == null) {
      notify('ad_choose_governorate');
      return false;
    }
    if (step.value == 1) {
      if (category.value == null) {
        notify('ad_choose_category');
        return false;
      }
      if (isFieldsLoading || fieldsError.value) {
        notify('ad_wait_fields');
        return false;
      }
      if (subcategories.isNotEmpty && subcategory.value == null) {
        notify('ad_choose_subcategory');
        return false;
      }
    }
    if (step.value == 2 && !validateDetails()) return false;
    if (step.value < 3) step.value++;
    return true;
  }

  bool validateDetails() {
    if (!(detailsFormKey.currentState?.validate() ?? false)) return false;
    const supported = [
      'text',
      'number',
      'toggle',
      'boolean',
      'select',
      'multi_select',
    ];
    for (final field in attributes) {
      final key = field.key;
      if (key == null || !supported.contains(field.inputType)) {
        notify('ad_unsupported_field');
        return false;
      }
      if (['toggle', 'select', 'multi_select'].contains(field.inputType) &&
          field.options.isEmpty) {
        notify('ad_invalid_options');
        return false;
      }
      if (attributeText.containsKey(key)) continue;
      final value = attributeValues[key];
      if (value == null || value.isEmpty || value == '[]') {
        if (field.isRequired == true) {
          Get.snackbar(
            translation('please_verify_data'),
            attributeLabel(field),
          );
          return false;
        }
        continue;
      }
      var valid = true;
      if (field.inputType == 'boolean') {
        valid = value == 'true' || value == 'false';
      } else if (field.inputType == 'toggle' || field.inputType == 'select') {
        valid = field.options.contains(value);
      } else if (field.inputType == 'multi_select') {
        final selected = selectedOptions(key);
        valid = selected.isNotEmpty && selected.every(field.options.contains);
      }
      if (!valid) {
        Get.snackbar(translation('please_verify_data'), attributeLabel(field));
        return false;
      }
    }
    return true;
  }

  Future<void> pickPhotos(ImageSource source) async {
    if (isSending.value || isPicking.value) return;
    if (photoCount >= 4) {
      notify('ad_max_photos');
      return;
    }
    isPicking.value = true;
    try {
      final List<XFile> picked;
      if (source == ImageSource.camera) {
        final file = await picker.pickImage(source: source);
        picked = file == null ? [] : [file];
      } else {
        picked = await picker.pickMultiImage();
      }
      if (isClosed) return;
      final remaining = 4 - photoCount;
      if (picked.length > remaining) notify('ad_max_photos');
      photos.addAll(picked.take(remaining));
    } catch (e) {
      print(e.toString());
      notify('ad_picker_failed');
    } finally {
      isPicking.value = false;
    }
  }

  void removeLocalPhoto(int index) {
    if (isSending.value) return;
    photos.removeAt(index);
    if (primaryIndex.value == index)
      primaryIndex.value = 0;
    else if (primaryIndex.value > index)
      primaryIndex.value--;
  }

  Future<void> removeUploadedPhoto(AdImageModel image) async {
    if (isSending.value || createdId == null || image.id == null) return;
    isSending.value = true;
    try {
      final result = await repository.deleteImage(createdId!, image.id!);
      var removed = false;
      result.fold(showError, (_) {
        uploadedPhotos.remove(image);
        removed = true;
      });
      if (removed) await refreshDetails();
    } finally {
      isSending.value = false;
    }
  }

  Future<void> locate() async {
    if (isLocating.value || isSending.value) return;
    isLocating.value = true;
    try {
      final data = await locationService.getCurrentLocation();
      if (isClosed) return;
      if (data?.latitude == null || data?.longitude == null) {
        notify('ad_location_unavailable');
      } else {
        location.value = LatLng(data!.latitude!, data.longitude!);
      }
    } finally {
      isLocating.value = false;
    }
  }

  CreateAdRequestModel requestModel() {
    final values = <String, String>{...attributeValues};
    for (final entry in attributeText.entries) {
      final text = entry.value.text.trim();
      if (text.isEmpty) continue;
      final field = attributes.firstWhere((field) => field.key == entry.key);
      if (field.inputType == 'number') {
        final parsed = number(text)!;
        values[entry.key] =
            parsed == parsed.truncateToDouble()
                ? parsed.toInt().toString()
                : parsed.toString();
      } else {
        values[entry.key] = text;
      }
    }
    return CreateAdRequestModel(
      categoryId: category.value?.id,
      subcategoryId: subcategory.value?.id,
      governorateId: governorate.value?.id,
      title: title.text.trim(),
      description: description.text.trim(),
      price: number(price.text),
      currency: currency,
      attributes: values,
      contactName: contactName.text.trim(),
      contactPhone: contactPhone.text.trim(),
      locationText: locationText.text.trim(),
      streetBuilding: streetBuilding.text.trim(),
      latitude: location.value?.latitude,
      longitude: location.value?.longitude,
    );
  }

  Future<void> submit() async {
    if (isSending.value || isPicking.value || isLocating.value) return;
    if (storage.getAccessToken().isEmpty) {
      notify('ad_login_required');
      return;
    }
    if (!(contactFormKey.currentState?.validate() ?? false)) return;
    if (photoCount == 0) {
      notify('ad_photo_required');
      return;
    }
    if (photoCount > 4) {
      notify('ad_max_photos');
      return;
    }
    if (imagesNeedReview.value) {
      notify('ad_review_images');
      return;
    }
    isSending.value = true;
    setRxRequestStatus(RequestStatus.loading);
    try {
      final model = requestModel();
      if (createdId == null) {
        final result = await repository.create(model);
        result.fold(
          (errors) {
            retryMayDuplicate.value = true;
            showError(errors);
          },
          (data) {
            createdId = data.id;
            shareSlug = data.shareSlug;
            if (createdId == null || createdId!.isEmpty) {
              createdId = null;
              retryMayDuplicate.value = true;
              notify('ad_missing_id');
            }
          },
        );
        if (createdId == null) return;
      } else {
        var updated = false;
        final result = await repository.update(createdId!, model);
        result.fold(showError, (_) => updated = true);
        if (!updated) return;
      }
      print(createdId);
      if (photos.isNotEmpty) {
        var uploaded = false;
        final result = await repository.upload(
          createdId!,
          photos.toList(),
          primaryIndex.value,
        );
        result.fold(
          (errors) {
            imagesNeedReview.value = true;
            showError(errors);
          },
          (images) {
            uploaded = true;
            for (final image in images) {
              uploadedPhotos.removeWhere(
                (old) => old.id != null && old.id == image.id,
              );
              uploadedPhotos.add(image);
            }
            photos.clear();
            primaryIndex.value = 0;
          },
        );
        if (!uploaded) {
          // بنجيب الصور المحفوظة قبل أي إعادة محاولة حتى يراجعها المستخدم.
          await refreshDetails();
          return;
        }
      }
      await refreshDetails();
      showResult.value = true;
    } catch (e) {
      print(e.toString());
      notify('something_went_wrong');
    } finally {
      isSending.value = false;
      setRxRequestStatus(RequestStatus.sucsess);
    }
  }

  Future<void> refreshDetails() async {
    if (createdId == null) return;
    final result = await repository.details(createdId!);
    if (isClosed) return;
    result.fold(showError, (data) {
      details.value = data;
      if (data.shareSlug != null) shareSlug = data.shareSlug;
      if (data.images != null) uploadedPhotos.assignAll(data.images!);
    });
  }

  Future<void> loadExisting(String id) async {
    if (isSending.value) return;
    // حتى فشل التحميل ما يحوّل التعديل لإنشاء إعلان جديد.
    createdId = id;
    existingAdError.value = false;
    isSending.value = true;
    try {
      final result = await repository.details(id);
      AdDetailsModel? loaded;
      result.fold(showError, (data) => loaded = data);
      final data = loaded;
      if (data == null ||
          data.categoryId == null ||
          data.governorateId == null) {
        existingAdError.value = true;
        return;
      }
      category.value = CategoriesModel(
        id: data.categoryId,
        nameAr: data.categoryName,
      );
      governorate.value = GovernorateModel(
        id: data.governorateId,
        nameAr: data.governorateName,
      );
      await loadCategoryFields();
      if (fieldsError.value) {
        existingAdError.value = true;
        return;
      }
      subcategory.value = subcategories.firstWhereOrNull(
        (item) => item.id == data.subcategoryId,
      );
      title.text = data.title ?? '';
      description.text = data.description ?? '';
      price.text = data.price?.toString() ?? '';
      currency = data.currency ?? 'USD';
      contactName.text = data.contactName ?? '';
      contactPhone.text = data.contactPhone ?? '';
      locationText.text = data.locationText ?? '';
      streetBuilding.text = data.streetBuilding ?? '';
      location.value =
          data.latitude == null || data.longitude == null
              ? null
              : LatLng(data.latitude!, data.longitude!);
      for (final spec in data.specs ?? <AdSpecModel>[]) {
        if (spec.key == null || spec.value == null) continue;
        final text = attributeText[spec.key];
        if (text != null)
          text.text = spec.value!;
        else
          attributeValues[spec.key!] = spec.value!;
      }
      details.value = data;
      uploadedPhotos.assignAll(data.images ?? []);
      shareSlug = data.shareSlug;
      step.value = 2;
    } catch (e) {
      print(e.toString());
      existingAdError.value = true;
      notify('something_went_wrong');
    } finally {
      isSending.value = false;
    }
  }

  void editAd() {
    showResult.value = false;
    step.value = 2;
  }

  void notify(String key) {
    if (!Get.isSnackbarOpen) {
      Get.snackbar(translation('general_attention'), translation(key));
    }
  }

  void showError(List<ErrorModel> errors) {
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
    _categoryRequest++;
    for (final text in [
      title,
      description,
      price,
      contactName,
      contactPhone,
      locationText,
      streetBuilding,
      ...attributeText.values,
    ]) {
      text.dispose();
    }
    super.onClose();
  }
}
