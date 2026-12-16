import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/models/apis/update_me_request_model.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/data/repositories/users_repository.dart';
import 'package:flutter/material.dart';

class PersonalInformationViewModel extends BaseViewModel {
  PersonalInformationViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.usersRepository,
    required this.navigationService,
  });

  final UsersRepository usersRepository;
  final NavigationService navigationService;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController fullNameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  bool get isSaving => isOperationLoading(OperationType.updateProfile);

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

  void goBack() => navigationService.pop();

  Future<void> savePersonalInfo() async {
    if (isSaving) return;

    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      showErrorMessage(translation('please_verify_data'));
      return;
    }

    UserModel? updatedUser;

    await runWithLoading(
      type: OperationType.updateProfile,
      action: () async {
        final result = await usersRepository.updateMe(
          request: UpdateMeRequestModel(
            fullName: fullNameController.text.trim(),
            email: emailController.text.trim(),
            phone: phoneController.text.trim(),
          ),
        );
        result.fold(showError, (data) => updatedUser = data);
      },
    );

    if (updatedUser != null) {
      navigationService.pop(updatedUser);
      showSuccessMessage(translation('profile_updated_successfully'));
    }
  }
}
