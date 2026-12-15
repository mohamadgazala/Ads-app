import 'package:Ads_app/core/base/base_controller.dart';
import 'package:Ads_app/core/enums/operation_type_enum.dart';
import 'package:Ads_app/core/services/theme_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/data/model/apis/profile_model.dart';
import 'package:Ads_app/data/model/apis/user_model.dart';
import 'package:Ads_app/data/model/error/error_model.dart';
import 'package:Ads_app/data/repository/users_repository.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_screen.dart';
import 'package:get/get.dart';

class ProfileController extends BaseController {
  ProfileController({
    required this.usersRepository,
    required this.themeService,
  });

  final UsersRepository usersRepository;
  final ThemeService themeService;

  final Rxn<ProfileModel> profile = Rxn<ProfileModel>();
  final RxList<AdCardModel> myAds = <AdCardModel>[].obs;
  final RxnString errorMessage = RxnString();
  final RxBool showAllAds = false.obs;

  UserModel? get user => profile.value?.user;

  bool get isProfileLoading =>
      rxOperationTypeList.contains(OperationType.profile);
  bool get isMyAdsLoading => rxOperationTypeList.contains(OperationType.myAds);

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
            if (data.user?.darkMode != null &&
                data.user!.darkMode != themeService.isDarkMode.value) {
              await themeService.setDarkMode(data.user!.darkMode!);
            }
          },
        );
      }),
    );
  }

  Future<void> getMyAds() async {
    await runFutureFunctionWithLoading(
      type: OperationType.myAds,
      function: usersRepository.getMyAds().then((result) {
        result.fold(_showError, (list) {
          myAds.assignAll(list);
        });
      }),
    );
  }

  void toggleShowAllAds() {
    showAllAds.value = !showAllAds.value;
  }

  Future<void> goToProfileDetails() async {
    await Get.to(() => const ProfileDetailsScreen());
    // لما يرجع المستخدم من إعدادات البروفايل منحدّث البيانات إذا عدّل اسمه أو صورته
    await getProfile();
  }

  String memberSinceYear() {
    final createdAt = user?.createdAt;
    if (createdAt == null || createdAt.isEmpty) return '';
    final parsed = DateTime.tryParse(createdAt);
    if (parsed == null) return '';
    return parsed.year.toString();
  }

  // تنسيق عدد المشاهدات بشكل مختصر مثل 2.4k
  static String formatCompactCount(int count) {
    if (count >= 1000000) {
      final value = count / 1000000;
      return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}M';
    }
    if (count >= 1000) {
      final value = count / 1000;
      return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}k';
    }
    return count.toString();
  }

  // تنسيق السعر مع الفواصل والعملة مثل $450,000
  static String formatPrice(double? price, String? currency) {
    if (price == null) return '';
    final intPart = price.truncate();
    final formattedInt = intPart.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    final symbol = (currency == null || currency.isEmpty || currency == 'USD')
        ? '\$'
        : '$currency ';
    return '$symbol$formattedInt';
  }

  // تنسيق تاريخ الإعلان النسبي مثل منذ يوم / منذ 4 أيام
  String formatTimeAgo(String? createdAt) {
    if (createdAt == null || createdAt.isEmpty) return '';
    final parsed = DateTime.tryParse(createdAt);
    if (parsed == null) return '';
    final diffDays = DateTime.now().difference(parsed).inDays;
    if (diffDays <= 0) return translation('time_ago_today');
    if (diffDays == 1) return translation('time_ago_day');
    return '${translation('time_ago_days_prefix')}$diffDays${translation('time_ago_days_suffix')}';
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
