class AppConstants {
  AppConstants._();

  static const String appName = 'ShootAndGlow';
  static const String tokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';

  // Pagination
  static const int defaultPageSize = 20;

  // Timeouts (milliseconds)
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 15000;
}
