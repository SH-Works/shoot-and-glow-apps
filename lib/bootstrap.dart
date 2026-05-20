import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'injection_container.dart';

/// Shared startup: preserve splash, init config/DI, then run the app.
/// Splash is removed after the first frame in [ShootAndGlowApp].
Future<void> bootstrap(AppConfig config) async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  AppConfig.initialize(config);
  await initDependencies();

  runApp(const ShootAndGlowApp());
}
