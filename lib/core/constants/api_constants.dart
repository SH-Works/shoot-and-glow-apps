import '../config/app_config.dart';

class ApiConstants {
  ApiConstants._();

  /// Returns the base URL for the currently active flavor.
  /// Always use this instead of a hardcoded string.
  static String get baseUrl => AppConfig.instance.apiBaseUrl;

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String me = '/auth/me';

  // Artists
  static const String artists = '/artists';
  static String artistById(String id) => '/artists/$id';
  static const String featuredArtists = '/artists/featured';

  // Photographers
  static const String photographers = '/photographers';
  static String photographerById(String id) => '/photographers/$id';
  static const String featuredPhotographers = '/photographers/featured';

  // Bookings
  static const String bookings = '/bookings';
  static String bookingById(String id) => '/bookings/$id';
  static String availableSlots(String providerId) =>
      '/providers/$providerId/slots';

  // Profile
  static const String profile = '/profile';
  static const String uploadProfilePhoto = '/profile/photo';

  // Reviews
  static String reviews(String providerId) => '/providers/$providerId/reviews';
}
