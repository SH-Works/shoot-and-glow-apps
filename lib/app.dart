import 'package:flutter/material.dart';

import 'core/config/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart';

class ShootAndGlowApp extends StatelessWidget {
  const ShootAndGlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig.instance.appName,
      // debugShowCheckedModeBanner: !AppConfig.instance.isProd,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: sl<AppRouter>().router,
    );
  }
}
