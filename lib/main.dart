// Default entry point — runs the DEV flavor.
// Use the flavor-specific entry points for each environment:
//
//   flutter run -t lib/main_dev.dart     --flavor dev
//   flutter run -t lib/main_staging.dart --flavor staging
//   flutter run -t lib/main_prod.dart    --flavor prod
//
// See README.md §"Flavors" for full details.

import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'core/config/app_config.dart';
import 'app.dart';
import 'injection_container.dart';

void main() async {
  // Keep the native splash on screen until we finish initializing.
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  AppConfig.initialize(AppConfig.dev);
  await initDependencies();

  // Remove the splash — Flutter draws the first frame immediately after.
  FlutterNativeSplash.remove();

  runApp(const ShootAndGlowApp());
}
