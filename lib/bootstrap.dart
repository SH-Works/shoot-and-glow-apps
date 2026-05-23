import 'package:flutter/widgets.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'injection_container.dart';

/// Shared startup → [ShootAndGlowApp] → Flutter [SplashPage] → login or home.
Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize(config);
  await initDependencies();
  runApp(const ShootAndGlowApp());
}
