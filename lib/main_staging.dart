import 'package:flutter/widgets.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'core/config/app_config.dart';
import 'app.dart';
import 'injection_container.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  AppConfig.initialize(AppConfig.staging);
  await initDependencies();

  FlutterNativeSplash.remove();
  runApp(const ShootAndGlowApp());
}
