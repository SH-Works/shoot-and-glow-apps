import 'package:flutter/material.dart';
import 'core/config/app_config.dart';
import 'app.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize(AppConfig.staging);
  await initDependencies();
  runApp(const ShootAndGlowApp());
}
