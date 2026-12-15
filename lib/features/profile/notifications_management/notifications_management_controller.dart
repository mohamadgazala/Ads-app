import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/notification_settings_model.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:get/get.dart';

class NotificationsManagementController extends BaseController {
  NotificationsManagementController({required this.usersRepository});

  final UsersRepository usersRepository;

  final Rxn<NotificationSettingsModel> settings =
      Rxn<NotificationSettingsModel>();
  final RxnString errorMessage = RxnString();
  final RxBool isUpdating = false.obs;

  bool get isFetching =>
      rxOperationTypeList.contains(OperationType.notificationSettings);

  @override
  void onInit() {
    super.onInit();
    getNotificationSettings();
  }

  Future<void> getNotificationSettings() async {
    errorMessage.value = null;
    await runFutureFunctionWithLoading(
      type: OperationType.notificationSettings,
      function: usersRepository.getNotificationSettings().then((result) {
        result.fold(
          (errors) {
            errorMessage.value = _extractErrorMessage(errors);
            _showError(errors);
          },
          (data) {
            settings.value = data;
          },
        );
      }),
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
    // نحدّث السويتش فوراً لتجربة سلسة، وإذا فشل السيرفر منرجّعه للحالة السابقة
    settings.value = updated;

    final result = await usersRepository.updateNotificationSettings(
      request: updated,
    );

    isUpdating.value = false;

    result.fold(
      (errors) {
        settings.value = previous;
        _showError(errors);
      },
      (data) {
        settings.value = data;
      },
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
