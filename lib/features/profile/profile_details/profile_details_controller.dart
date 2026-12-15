import 'dart:io';
import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/language_service.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/language_model.dart';
import 'package:Ads_app/data/model/apis/profile_model.dart';
import 'package:Ads_app/data/model/apis/update_settings_request_model.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/auth_repository.dart';
import 'package:Ads_app/data/repository/content_repository.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:Ads_app/features/auth/login/login_screen.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_screen.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_screen.dart';
import 'package:Ads_app/shared/widget/webviewwidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileDetailsController extends BaseController {
  ProfileDetailsController({
    required this.usersRepository,
    required this.authRepository,
    required this.contentRepository,
    required this.storage,
    required this.languageService,
    required this.themeService,
    required this.imagePickerService,
  });

  final UsersRepository usersRepository;
  final AuthRepository authRepository;
  final ContentRepository contentRepository;
  final LocalStorageService storage;
  final LanguageService languageService;
  final ThemeService themeService;
  final ImagePickerService imagePickerService;

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();
  final RxnString errorMessage = RxnString();
  final RxString currentLocale = ''.obs;

  String termsUrl = '';
  String privacyUrl = '';

  UserModel? get user => profile.value?.user;

  bool get isProfileLoading =>
      rxOperationTypeList.contains(OperationType.profile);
  bool get isAvatarUploading =>
      rxOperationTypeList.contains(OperationType.uploadAvatar);
  bool get isUpdatingSettings =>
      rxOperationTypeList.contains(OperationType.updateSettings);
  bool get isLoggingOut => rxOperationTypeList.contains(OperationType.logout);
  bool get isDeletingAccount =>
      rxOperationTypeList.contains(OperationType.deleteAccount);

  @override
  void onInit() {
    super.onInit();
    currentLocale.value = languageService.appLanguage;
    getProfile();
    getLinks();
  }

  Future<void> getProfile() async {
    errorMessage.value = null;
    await runFutureFunctionWithLoading(
      type: OperationType.profile,
      function: usersRepository.getMe().then((result) async {
        await result.fold<Future<void>>(
          (errors) async {
            errorMessage.value = _extractErrorMessage(errors);
            _showError(errors);
          },
          (data) async {
            profile.value = data;
            // مزامنة الوضع الداكن مع قيمة السيرفر لو رجعت
            if (data.user?.darkMode != null &&
                data.user!.darkMode != themeService.isDarkMode.value) {
              await themeService.setDarkMode(data.user!.darkMode!);
            }
          },
        );
      }),
    );
  }

  Future<void> getLinks() async {
    final result = await contentRepository.links();
    result.fold((l) {}, (r) {
      termsUrl = r.termsUrl ?? '';
      privacyUrl = r.privacyUrl ?? '';
    });
  }

  // استخراج سنة الانضمام من created_at لعرضها تحت الاسم
  String memberSinceYear() {
    final createdAt = user?.createdAt;
    if (createdAt == null || createdAt.isEmpty) return '';
    final parsed = DateTime.tryParse(createdAt);
    if (parsed == null) return '';
    return parsed.year.toString();
  }

  String get currentLanguageLabel {
    switch (currentLocale.value) {
      case 'ar':
        return translation('arabic_language');
      case 'tr':
        return translation('turkish_language');
      default:
        return translation('english_language');
    }
  }

  // الانتقال لشاشة تعديل المعلومات الشخصية وتحديث البيانات فور الرجوع
  Future<void> goToPersonalInformation() async {
    final result = await Get.to(
      () => PersonalInformationScreen(initialUser: user),
    );
    if (result is UserModel) {
      _updateLocalUser(result);
    }
  }

  // اختيار أو التقاط صورة ثم رفعها للسيرفر
  Future<void> pickAndUploadAvatar(ImageSource source) async {
    if (isAvatarUploading) return;

    final File? file = await imagePickerService.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );

    if (file == null) return;

    await runFutureFunctionWithLoading(
      type: OperationType.uploadAvatar,
      function: usersRepository.uploadAvatar(filePath: file.path).then((
        result,
      ) {
        result.fold(_showError, (updatedUser) {
          _updateLocalUser(updatedUser);
          Get.snackbar(
            translation('success_title'),
            translation('avatar_updated_successfully'),
          );
        });
      }),
    );
  }

  Future<void> changeLanguage(String culture) async {
    if (currentLocale.value == culture || isUpdatingSettings) return;

    final Locale newLocale = switch (culture) {
      'ar' => const Locale('ar', 'SA'),
      'tr' => const Locale('tr', 'TR'),
      _ => const Locale('en', 'US'),
    };

    Get.updateLocale(newLocale);
    storage.saveAppLanguage(
      langModel: LanguageModel(id: '', culture: culture, isActive: true),
    );
    languageService.refreshAppLanguage();
    currentLocale.value = culture;

    await runFutureFunctionWithLoading(
      type: OperationType.updateSettings,
      function: usersRepository
          .updateSettings(
            request: UpdateSettingsRequestModel(locale: culture),
          )
          .then((result) {
            result.fold(_showError, _updateLocalUser);
          }),
    );
  }

  Future<void> toggleDarkMode(bool value) async {
    if (isUpdatingSettings) return;

    final previous = themeService.isDarkMode.value;
    await themeService.setDarkMode(value);

    await runFutureFunctionWithLoading(
      type: OperationType.updateSettings,
      function: usersRepository
          .updateSettings(
            request: UpdateSettingsRequestModel(darkMode: value),
          )
          .then((result) async {
            await result.fold<Future<void>>(
              (errors) async {
                // إذا فشل السيرفر منرجع الثيم للحالة السابقة
                await themeService.setDarkMode(previous);
                _showError(errors);
              },
              (updatedUser) async {
                _updateLocalUser(updatedUser);
              },
            );
          }),
    );
  }

  void goToNotificationsManagement() {
    Get.to(() => const NotificationsManagementScreen());
  }

  void openPrivacyPolicy() {
    _openWebPage(privacyUrl, translation('usage_policy'));
  }

  void openTermsAndConditions() {
    _openWebPage(termsUrl, translation('terms_and_conditions'));
  }

  void _openWebPage(String url, String title) {
    if (url.isEmpty) {
      Get.snackbar(
        translation('error_title'),
        translation('something_went_wrong'),
      );
      return;
    }
    Get.to(() => WebViewScreen(url: url, title: title));
  }

  Future<void> logout() async {
    if (isLoggingOut) return;

    await runFutureFunctionWithLoading(
      type: OperationType.logout,
      function: authRepository.logout().then((result) async {
        await result.fold<Future<void>>(
          (errors) async {
            _showError(errors);
          },
          (_) async {
            await storage.clearSession();
            Get.offAll(() => const LoginScreen());
          },
        );
      }),
    );
  }

  Future<void> deleteAccount() async {
    if (isDeletingAccount) return;

    await runFutureFunctionWithLoading(
      type: OperationType.deleteAccount,
      function: authRepository.deleteAccount().then((result) async {
        await result.fold<Future<void>>(
          (errors) async {
            _showError(errors);
          },
          (_) async {
            await storage.clearSession();
            Get.offAll(() => const LoginScreen());
          },
        );
      }),
    );
  }

  void _updateLocalUser(UserModel updatedUser) {
    final current = profile.value;
    profile.value = ProfileModel(
      user: updatedUser,
      activeAdsCount: current?.activeAdsCount,
      totalViews: current?.totalViews,
      soldCount: current?.soldCount,
    );
  }

  String _extractErrorMessage(List<ErrorModel> errors) {
    if (errors.isNotEmpty &&
        errors.first.message != null &&
        errors.first.message!.isNotEmpty) {
      return errors.first.message!;
    }
    return translation('something_went_wrong');
  }

  void _showError(List<ErrorModel> errors) {
    if (Get.isSnackbarOpen) return;
    Get.snackbar(translation('error_title'), _extractErrorMessage(errors));
  }
}
