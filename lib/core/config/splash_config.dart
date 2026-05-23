/// Skip Flutter splash page — go straight to login.
/// `flutter run --dart-define=SKIP_SPLASH=true`
const bool kSkipFlutterSplash = bool.fromEnvironment(
  'SKIP_SPLASH',
  defaultValue: false,
);

/// Stay on Flutter splash only (design / hot reload). No navigation to login.
/// `flutter run --dart-define=SPLASH_DEBUG=true`
const bool kSplashDebugOnly = bool.fromEnvironment(
  'SPLASH_DEBUG',
  defaultValue: false,
);
