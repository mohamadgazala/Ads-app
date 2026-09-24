class NetworkConstants {
  static const String baseApi = '/api/';

  static String getFullSubRoute(String subRoute) {
    return baseApi + subRoute;
  }
}
