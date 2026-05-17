import 'app_flavor.dart';

/// Holds all environment-specific configuration for the current run.
///
/// Initialized once at app startup via one of the flavor entry points
/// (main_dev.dart / main_staging.dart / main_prod.dart).
/// Accessed throughout the app as a singleton via [AppConfig.instance].
class AppConfig {
  AppConfig._({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.connectTimeoutMs,
    required this.receiveTimeoutMs,
    required this.enableLogging,
    required this.sentryDsn,
  });

  // ── Singleton ──────────────────────────────────────────────────────────────

  static late AppConfig _instance;

  static AppConfig get instance => _instance;

  static void initialize(AppConfig config) {
    _instance = config;
  }

  // ── Fields ─────────────────────────────────────────────────────────────────

  final AppFlavor flavor;

  /// Human-readable name shown in the app bar / about screen.
  final String appName;

  /// The full base URL for the REST API (no trailing slash).
  final String apiBaseUrl;

  /// Dio connect timeout in milliseconds.
  final int connectTimeoutMs;

  /// Dio receive timeout in milliseconds.
  final int receiveTimeoutMs;

  /// Whether to print network request/response logs (PrettyDioLogger).
  final bool enableLogging;

  /// Sentry DSN for crash reporting (empty string = disabled).
  final String sentryDsn;

  // ── Convenience helpers ───────────────────────────────────────────────────

  bool get isDev => flavor == AppFlavor.dev;
  bool get isStaging => flavor == AppFlavor.staging;
  bool get isProd => flavor == AppFlavor.prod;

  @override
  String toString() =>
      'AppConfig(flavor: ${flavor.name}, apiBaseUrl: $apiBaseUrl)';

  // ── Pre-built configs ─────────────────────────────────────────────────────

  static AppConfig get dev => AppConfig._(
        flavor: AppFlavor.dev,
        appName: 'Shoot & Glow Dev',
        apiBaseUrl: 'https://api-dev.shootandglow.com/api/v1',
        connectTimeoutMs: 30000,
        receiveTimeoutMs: 30000,
        enableLogging: true,
        sentryDsn: '',
      );

  static AppConfig get staging => AppConfig._(
        flavor: AppFlavor.staging,
        appName: 'Shoot & Glow Staging',
        apiBaseUrl: 'https://api-staging.shootandglow.com/api/v1',
        connectTimeoutMs: 20000,
        receiveTimeoutMs: 20000,
        enableLogging: true,
        sentryDsn: 'https://staging-key@sentry.io/123',
      );

  static AppConfig get prod => AppConfig._(
        flavor: AppFlavor.prod,
        appName: 'Shoot & Glow',
        apiBaseUrl: 'https://api.shootandglow.com/api/v1',
        connectTimeoutMs: 15000,
        receiveTimeoutMs: 15000,
        enableLogging: false,
        sentryDsn: 'https://prod-key@sentry.io/456',
      );
}
