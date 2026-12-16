class NetworkConstants {
  NetworkConstants._();

  static const String baseUrl = 'ads-api.digisou-ltd.com';
  static const String baseApi = '/api/';

  static String getFullSubRoute(String subRoute) => baseApi + subRoute;
}
