// Default entry point — runs the DEV flavor.
// Use the flavor-specific entry points for each environment:
//
//   flutter run -t lib/main_dev.dart     --flavor dev
//   flutter run -t lib/main_staging.dart --flavor staging
//   flutter run -t lib/main_prod.dart    --flavor prod
//
// See README.md §"Flavors" for full details.

import 'bootstrap.dart';
import 'core/config/app_config.dart';

void main() => bootstrap(AppConfig.dev);
