import 'package:Ads_app/core/routing/app_routes.dart';
import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/data/models/apis/user_model.dart';
import 'package:Ads_app/features/auth/create_account/create_account_screen.dart';
import 'package:Ads_app/features/auth/forget_password/forget_password_screen.dart';
import 'package:Ads_app/features/auth/forget_password/reset_password_screen.dart';
import 'package:Ads_app/features/auth/login/login_screen.dart';
import 'package:Ads_app/features/main/main_screen.dart';
import 'package:Ads_app/features/profile/notifications_management/notifications_management_screen.dart';
import 'package:Ads_app/features/profile/personal_information/personal_information_screen.dart';
import 'package:Ads_app/features/profile/profile_details/profile_details_screen.dart';
import 'package:Ads_app/features/search/search_screen.dart';
import 'package:Ads_app/features/splash/splash_screen.dart';
import 'package:Ads_app/shared/widgets/web_view_screen.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: NavigationService.navigatorKey,
    initialLocation: AppRoutes.splash,
    observers: [BotToastNavigatorObserver()],
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.createAccount,
        builder: (_, __) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgetPassword,
        builder: (_, __) => const ForgetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (_, __) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.main,
        builder: (_, __) => const MainScreen(),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (_, state) {
          final args = state.extra is SearchRouteArgs
              ? state.extra as SearchRouteArgs
              : null;
          return SearchScreen(initialCategoryId: args?.initialCategoryId);
        },
      ),
      GoRoute(
        path: AppRoutes.profileDetails,
        builder: (_, __) => const ProfileDetailsScreen(),
      ),
      GoRoute(
        path: AppRoutes.personalInformation,
        builder: (_, state) {
          final user = state.extra is UserModel
              ? state.extra as UserModel
              : null;
          return PersonalInformationScreen(initialUser: user);
        },
      ),
      GoRoute(
        path: AppRoutes.notificationsManagement,
        builder: (_, __) => const NotificationsManagementScreen(),
      ),
      GoRoute(
        path: AppRoutes.webView,
        builder: (_, state) {
          final args = state.extra as WebViewRouteArgs;
          return WebViewScreen(url: args.url, title: args.title);
        },
      ),
    ],
  );
}
