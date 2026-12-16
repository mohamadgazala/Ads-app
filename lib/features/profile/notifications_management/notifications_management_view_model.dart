import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/data/models/apis/notification_settings_model.dart';
import 'package:Ads_app/data/repositories/users_repository.dart';
import 'package:get/get.dart';

class NotificationsManagementViewModel extends BaseViewModel {
  NotificationsManagementViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.usersRepository,
    required this.navigationService,
  });

  final UsersRepository usersRepository;
  final NavigationService navigationService;

  final Rxn<NotificationSettingsModel> settings =
      Rxn<NotificationSettingsModel>();
  final RxnString errorMessage = RxnString();
  final RxBool isUpdating = false.obs;

  bool get isFetching => isOperationLoading(OperationType.notificationSettings);

  @override
  void onInit() {
    super.onInit();
    getNotificationSettings();
  }

  void goBack() => navigationService.pop();

  Future<void> getNotificationSettings() async {
    errorMessage.value = null;
    await runWithLoading(
      type: OperationType.notificationSettings,
      action: () async {
        final result = await usersRepository.getNotificationSettings();
        result.fold(
          (errors) {
            errorMessage.value = extractErrorMessage(errors);
            showError(errors);
          },
          (data) => settings.value = data,
        );
      },
    );
  }

  Future<void> toggleMessages(bool value) async {
    final current = settings.value;
    if (current == null || isUpdating.value) return;
    await _updateSettings(current.copyWith(messages: value), previous: current);
  }

  Future<void> toggleAdStatus(bool value) async {
    final current = settings.value;
    if (current == null || isUpdating.value) return;
    await _updateSettings(current.copyWith(adStatus: value), previous: current);
  }

  Future<void> toggleMarketing(bool value) async {
    final current = settings.value;
    if (current == null || isUpdating.value) return;
    await _updateSettings(
      current.copyWith(marketing: value),
      previous: current,
    );
  }

  Future<void> _updateSettings(
    NotificationSettingsModel updated, {
    required NotificationSettingsModel previous,
  }) async {
    isUpdating.value = true;
    settings.value = updated;

    final result = await usersRepository.updateNotificationSettings(
      request: updated,
    );

    isUpdating.value = false;

    result.fold(
      (errors) {
        settings.value = previous;
        showError(errors);
      },
      (data) => settings.value = data,
    );
  }
}
