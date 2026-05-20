import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'core/config/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart';

class ShootAndGlowApp extends StatefulWidget {
  const ShootAndGlowApp({super.key});

  @override
  State<ShootAndGlowApp> createState() => _ShootAndGlowAppState();
}

class _ShootAndGlowAppState extends State<ShootAndGlowApp> {
  @override
  void initState() {
    super.initState();
    // Dismiss splash only after Flutter has a widget tree and first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig.instance.appName,
      debugShowCheckedModeBanner: !AppConfig.instance.isProd,
      theme: AppTheme.light,
      routerConfig: sl<AppRouter>().router,
    );
  }
}
