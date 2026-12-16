import 'dart:io';
import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/dialog_service.dart';
import 'package:Ads_app/core/services/image_picker_service.dart';
import 'package:Ads_app/core/services/session_service.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/profile_model.dart';
import 'package:Ads_app/data/models/apis/update_settings_request_model.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/data/repositories/auth_repository.dart';
import 'package:Ads_app/data/repositories/content_repository.dart';
import 'package:Ads_app/data/repositories/users_repository.dart';
import 'package:Ads_app/features/profile/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileDetailsViewModel extends BaseViewModel {
  ProfileDetailsViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.usersRepository,
    required this.authRepository,
    required this.contentRepository,
    required this.sessionService,
    required this.themeService,
    required this.imagePickerService,
    required this.navigationService,
    required this.dialogService,
    required this.profileViewModel,
  });

  final UsersRepository usersRepository;
  final AuthRepository authRepository;
  final ContentRepository contentRepository;
  final SessionService sessionService;
  final ThemeService themeService;
  final ImagePickerService imagePickerService;
  final NavigationService navigationService;
  final DialogService dialogService;
  final ProfileViewModel profileViewModel;

  // بيانات البروفايل مصدرها الوحيد ProfileViewModel (قبل كان كل واحد بيجلبها لحاله)
  Rxn<ProfileModel> get profile => profileViewModel.profile;
  RxnString get errorMessage => profileViewModel.errorMessage;
  final RxString currentLocale = ''.obs;
  final RxBool isDarkMode = false.obs;

  String termsUrl = '';
  String privacyUrl = '';

  UserModel? get user => profile.value?.user;

  bool get isProfileLoading => profileViewModel.isProfileLoading;
  bool get isAvatarUploading => isOperationLoading(OperationType.uploadAvatar);
  bool get isUpdatingSettings =>
      isOperationLoading(OperationType.updateSettings);
  bool get isLoggingOut => isOperationLoading(OperationType.logout);
  bool get isDeletingAccount => isOperationLoading(OperationType.deleteAccount);

  @override
  void onInit() {
    super.onInit();
    currentLocale.value = languageService.appLanguage;
    isDarkMode.value = themeService.isDarkMode;
    _loadLinks();
  }

  Future<void> getProfile() => profileViewModel.getProfile();

  Future<void> _loadLinks() async {
    final result = await contentRepository.links();
    result.fold((_) {}, (r) {
      termsUrl = r.termsUrl ?? '';
      privacyUrl = r.privacyUrl ?? '';
    });
  }

  String memberSinceYear() => profileViewModel.memberSinceYear();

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

  void goBack() => navigationService.pop();

  Future<void> goToPersonalInformation() async {
    final result = await navigationService.pushPersonalInformation(user);
    if (result != null) _updateLocalUser(result);
  }

  void goToNotificationsManagement() =>
      navigationService.pushNotificationsManagement();

  void openPrivacyPolicy() =>
      _openWebPage(privacyUrl, translation('usage_policy'));

  void openTermsAndConditions() =>
      _openWebPage(termsUrl, translation('terms_and_conditions'));

  Future<void> openAvatarPicker() async {
    if (isAvatarUploading) return;
    final source = await dialogService.showOptionsSheet<ImageSource>(
      title: translation('change_profile_picture'),
      options: [
        SheetOption<ImageSource>(
          value: ImageSource.camera,
          label: translation('take_photo_camera'),
          leading: SvgPicture.asset(
            'assets/images/profile/camera 1.svg',
            width: 22,
            height: 22,
          ),
        ),
        SheetOption<ImageSource>(
          value: ImageSource.gallery,
          label: translation('choose_photo_gallery'),
          leading: SvgPicture.asset(
            'assets/images/profile/gallery-wide 1.svg',
            width: 22,
            height: 22,
          ),
        ),
      ],
    );
    if (source != null) await pickAndUploadAvatar(source);
  }

  Future<void> pickAndUploadAvatar(ImageSource source) async {
    if (isAvatarUploading) return;
    final File? file = await imagePickerService.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (file == null) return;

    await runWithLoading(
      type: OperationType.uploadAvatar,
      action: () async {
        final result = await usersRepository.uploadAvatar(filePath: file.path);
        result.fold(showError, (updatedUser) {
          _updateLocalUser(updatedUser);
          showSuccessMessage(translation('avatar_updated_successfully'));
        });
      },
    );
  }

  Future<void> openLanguagePicker() async {
    final code = await dialogService.showOptionsSheet<String>(
      title: translation('choose_language'),
      options: [
        SheetOption<String>(
          value: 'ar',
          label: translation('arabic_language'),
          isSelected: currentLocale.value == 'ar',
        ),
        SheetOption<String>(
          value: 'en',
          label: translation('english_language'),
          isSelected: currentLocale.value == 'en',
        ),
        SheetOption<String>(
          value: 'tr',
          label: translation('turkish_language'),
          isSelected: currentLocale.value == 'tr',
        ),
      ],
    );
    if (code != null) await changeLanguage(code);
  }

  Future<void> changeLanguage(String culture) async {
    if (currentLocale.value == culture || isUpdatingSettings) return;

    await languageService.changeLanguage(culture);
    currentLocale.value = culture;

    await runWithLoading(
      type: OperationType.updateSettings,
      action: () async {
        final result = await usersRepository.updateSettings(
          request: UpdateSettingsRequestModel(locale: culture),
        );
        result.fold(showError, _updateLocalUser);
      },
    );
  }

  Future<void> toggleDarkMode(bool value) async {
    if (isUpdatingSettings) return;

    final previous = themeService.isDarkMode;
    isDarkMode.value = value;
    await themeService.setDarkMode(value);

    await runWithLoading(
      type: OperationType.updateSettings,
      action: () async {
        final result = await usersRepository.updateSettings(
          request: UpdateSettingsRequestModel(darkMode: value),
        );
        await result.fold<Future<void>>(
          (errors) async {
            isDarkMode.value = previous;
            await themeService.setDarkMode(previous);
            showError(errors);
          },
          (updatedUser) async => _updateLocalUser(updatedUser),
        );
      },
    );
  }

  Future<void> confirmAndLogout() async {
    if (isLoggingOut) return;
    final confirmed = await dialogService.showConfirmationDialog(
      title: translation('confirm_logout_title'),
      body: translation('confirm_logout_body'),
      confirmText: translation('logout_button'),
      cancelText: translation('general_cancel'),
      confirmColor: AppColors.primary,
      icon: Image.asset(
        'assets/images/profile/logout-3 1.png',
        width: 26,
        height: 26,
      ),
    );
    if (!confirmed) return;

    await runWithFullLoading(
      action: () async {
        final result = await authRepository.logout();
        await result.fold<Future<void>>(
          (errors) async => showError(errors),
          (_) async {
            await sessionService.clear();
            navigationService.goToLogin();
          },
        );
      },
    );
  }

  Future<void> confirmAndDeleteAccount() async {
    if (isDeletingAccount) return;
    final confirmed = await dialogService.showConfirmationDialog(
      title: translation('confirm_delete_account_title'),
      body: translation('confirm_delete_account_body'),
      confirmText: translation('delete_account'),
      cancelText: translation('general_cancel'),
      confirmColor: AppColors.red,
      icon: Image.asset(
        'assets/images/profile/delete-2 1.png',
        width: 26,
        height: 26,
      ),
    );
    if (!confirmed) return;

    await runWithFullLoading(
      action: () async {
        final result = await authRepository.deleteAccount();
        await result.fold<Future<void>>(
          (errors) async => showError(errors),
          (_) async {
            await sessionService.clear();
            navigationService.goToLogin();
          },
        );
      },
    );
  }

  void _openWebPage(String url, String title) {
    if (url.isEmpty) {
      showErrorMessage(translation('something_went_wrong'));
      return;
    }
    navigationService.pushWebView(url: url, title: title);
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
}
