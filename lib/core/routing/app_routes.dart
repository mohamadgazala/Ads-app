/// أسماء المسارات بمكان واحد لتفادي الأخطاء الإملائية بالـ strings.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String createAccount = '/create-account';
  static const String forgetPassword = '/forget-password';
  static const String resetPassword = '/reset-password';
  static const String main = '/main';
  static const String search = '/search';
  static const String profileDetails = '/profile/details';
  static const String personalInformation = '/profile/personal-info';
  static const String notificationsManagement = '/profile/notifications';
  static const String webView = '/web-view';
}

class SearchRouteArgs {
  const SearchRouteArgs({this.initialCategoryId});
  final String? initialCategoryId;
}

class WebViewRouteArgs {
  const WebViewRouteArgs({required this.url, required this.title});
  final String url;
  final String title;
}
