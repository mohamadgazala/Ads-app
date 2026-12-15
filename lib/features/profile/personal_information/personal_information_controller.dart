import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/update_me_request_model.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInformationController extends BaseController {
  PersonalInformationController({required this.usersRepository});

  final UsersRepository usersRepository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController fullNameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  final RegExp emailReq = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  bool get isSaving =>
      rxOperationTypeList.contains(OperationType.updateProfile);

  @override
  void onInit() {
    super.onInit();
    fullNameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
  }

  void initWithUser(UserModel? user) {
    fullNameController.text = user?.fullName ?? '';
    emailController.text = user?.email ?? '';
    phoneController.text = user?.phone ?? '';
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  Future<void> savePersonalInfo() async {
    if (isSaving) return;

    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      Get.snackbar(
        translation('error_title'),
        translation('please_verify_data'),
      );
      return;
    }

    UserModel? updatedUser;

    await runFutureFunctionWithLoading(
      type: OperationType.updateProfile,
      function: usersRepository
          .updateMe(
            request: UpdateMeRequestModel(
              fullName: fullNameController.text.trim(),
              email: emailController.text.trim(),
              phone: phoneController.text.trim(),
            ),
          )
          .then((result) {
            result.fold(_showError, (data) {
              updatedUser = data;
            });
          }),
    );

    if (updatedUser != null) {
      Get.back(result: updatedUser);
      Get.snackbar(
        translation('success_title'),
        translation('profile_updated_successfully'),
      );
    }
  }

  void _showError(List<ErrorModel> errors) {
    if (Get.isSnackbarOpen) return;
    final message =
        errors.isNotEmpty &&
            errors.first.message != null &&
            errors.first.message!.isNotEmpty
        ? errors.first.message!
        : translation('something_went_wrong');
    Get.snackbar(translation('error_title'), message);
  }
}
