import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/splash_config.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/routes.dart';
import '../../../../injection_container.dart';
import '../widgets/splash_screen.dart';

/// Flutter splash screen — shows [SplashScreen], then login or home.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  /// Minimum time the splash stays visible (feels intentional, not a flash).
  static const Duration minDisplayDuration = Duration(milliseconds: 1800);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoAnimation;
  late final Animation<double> _titleAnimation;
  late final Animation<double> _subtitleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _logoAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOutCubic),
    );
    _titleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.22, 0.75, curve: Curves.easeOutCubic),
    );
    _subtitleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 1.0, curve: Curves.easeOutCubic),
    );

    _controller.forward();

    if (!kSplashDebugOnly) {
      _navigateWhenReady();
    }
  }

  Future<void> _navigateWhenReady() async {
    final storage = sl<FlutterSecureStorage>();
    String? token;

    await Future.wait([
      Future<void>.delayed(SplashPage.minDisplayDuration),
      _readToken(storage).then((value) => token = value),
    ]);

    if (!mounted) return;

    final isAuthenticated = token != null && token!.isNotEmpty;
    context.go(isAuthenticated ? Routes.home : Routes.login);
  }

  Future<String?> _readToken(FlutterSecureStorage storage) async {
    try {
      return storage.read(key: AppConstants.tokenKey);
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreen(
      logoAnimation: _logoAnimation,
      titleAnimation: _titleAnimation,
      subtitleAnimation: _subtitleAnimation,
    );
  }
}
