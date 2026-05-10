// Default entry point — runs the DEV flavor.
// Use the flavor-specific entry points for each environment:
//
//   flutter run -t lib/main_dev.dart     --flavor dev
//   flutter run -t lib/main_staging.dart --flavor staging
//   flutter run -t lib/main_prod.dart    --flavor prod
//
// See README.md §"Flavors" for full details.

import 'package:flutter/material.dart';
import 'core/config/app_config.dart';
import 'app.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize(AppConfig.dev);
  await initDependencies();
  runApp(const ShootAndGlowApp());
}
