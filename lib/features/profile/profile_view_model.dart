import 'package:Ads_app/core/base/base_view_model.dart';
import 'package:Ads_app/core/enums/operation_type.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/core/utils/app_formatters.dart';
import 'package:Ads_app/data/models/apis/ad_card_model.dart';
import 'package:Ads_app/data/models/apis/profile_model.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/data/repositories/users_repository.dart';
import 'package:get/get.dart';

class ProfileViewModel extends BaseViewModel {
  ProfileViewModel({
    required super.feedbackService,
    required super.languageService,
    required this.usersRepository,
    required this.themeService,
    required this.navigationService,
  });

  final UsersRepository usersRepository;
  final ThemeService themeService;
  final NavigationService navigationService;

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();
  final RxList<AdCardModel> myAds = <AdCardModel>[].obs;
  final RxnString errorMessage = RxnString();
  final RxBool showAllAds = false.obs;

  UserModel? get user => profile.value?.user;

  bool get isProfileLoading => isOperationLoading(OperationType.profile);
  bool get isMyAdsLoading => isOperationLoading(OperationType.myAds);

  List<AdCardModel> get displayedAds =>
      showAllAds.value ? myAds : myAds.take(3).toList();

  @override
  void onInit() {
    super.onInit();
    loadAll();
  }

  Future<void> loadAll() async {
    await Future.wait([getProfile(), getMyAds()]);
  }

  Future<void> getProfile() async {
    errorMessage.value = null;
    await runWithLoading(
      type: OperationType.profile,
      action: () async {
        final result = await usersRepository.getMe();
        await result.fold<Future<void>>(
          (errors) async {
            errorMessage.value = extractErrorMessage(errors);
            showError(errors);
          },
          (data) async {
            profile.value = data;
            if (data.user?.darkMode != null &&
                data.user!.darkMode != themeService.isDarkMode) {
              await themeService.setDarkMode(data.user!.darkMode!);
            }
          },
        );
      },
    );
  }

  Future<void> getMyAds() async {
    await runWithLoading(
      type: OperationType.myAds,
      action: () async {
        final result = await usersRepository.getMyAds();
        result.fold(showError, myAds.assignAll);
      },
    );
  }

  void toggleShowAllAds() => showAllAds.value = !showAllAds.value;

  Future<void> goToProfileDetails() async {
    await navigationService.pushProfileDetails();
    // لما يرجع المستخدم من الإعدادات منحدّث البيانات إذا عدّل اسمه أو صورته
    await getProfile();
  }

  String memberSinceYear() => AppFormatters.yearFromIso(user?.createdAt);
}
