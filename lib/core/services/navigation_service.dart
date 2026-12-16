import 'package:Ads_app/core/routing/app_router.dart';
import 'package:Ads_app/core/routing/app_routes.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// خدمة التنقلات المفصولة: تغلف go_router بمكان واحد بدل Get.to / Get.offAll.
class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  GoRouter get _router => AppRouter.router;

  BuildContext? get currentContext => navigatorKey.currentContext;

  void go(String location, {Object? extra}) =>
      _router.go(location, extra: extra);

  Future<T?> push<T extends Object?>(String location, {Object? extra}) =>
      _router.push<T>(location, extra: extra);

  void pushReplacement(String location, {Object? extra}) =>
      _router.pushReplacement(location, extra: extra);

  void pop<T extends Object?>([T? result]) {
    if (_router.canPop()) {
      _router.pop(result);
    }
  }

  bool canPop() => _router.canPop();

  // ---- مسارات التطبيق الجاهزة ----

  void goToLogin() => go(AppRoutes.login);

  void goToMain() => go(AppRoutes.main);

  Future<void> pushCreateAccount() => push(AppRoutes.createAccount);

  Future<void> pushForgetPassword() => push(AppRoutes.forgetPassword);

  Future<void> pushResetPassword() => push(AppRoutes.resetPassword);

  Future<void> pushSearch({String? initialCategoryId}) => push(
    AppRoutes.search,
    extra: SearchRouteArgs(initialCategoryId: initialCategoryId),
  );

  Future<void> pushProfileDetails() => push(AppRoutes.profileDetails);

  Future<UserModel?> pushPersonalInformation(UserModel? initialUser) =>
      push<UserModel>(AppRoutes.personalInformation, extra: initialUser);

  Future<void> pushNotificationsManagement() =>
      push(AppRoutes.notificationsManagement);

  Future<void> pushWebView({required String url, required String title}) =>
      push(AppRoutes.webView, extra: WebViewRouteArgs(url: url, title: title));
}
