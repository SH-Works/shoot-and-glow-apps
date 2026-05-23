import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'splash_brand_text.dart';

/// Flutter splash UI — edit layout, sizes, and animation here.
class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
    this.logoAnimation,
    this.titleAnimation,
    this.subtitleAnimation,
  });

  final Animation<double>? logoAnimation;
  final Animation<double>? titleAnimation;
  final Animation<double>? subtitleAnimation;

  static const logoAsset = 'assets/icons/App_Store_1024x1024.png';
  static const backgroundColor = Color(0xFFFFFFFF);

  /// Logo size on screen (hot-reload friendly when using [SplashPage]).
  static const double logoSize = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: _SplashContent(
            logoAnimation: logoAnimation,
            titleAnimation: titleAnimation,
            subtitleAnimation: subtitleAnimation,
          ),
        ),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent({
    this.logoAnimation,
    this.titleAnimation,
    this.subtitleAnimation,
  });

  final Animation<double>? logoAnimation;
  final Animation<double>? titleAnimation;
  final Animation<double>? subtitleAnimation;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // _wrapEntrance(
        //   animation: logoAnimation,
        //   child: const _SplashLogoImage(),
        // ),
        const SizedBox(height: 28),
        _wrapEntrance(
          animation: titleAnimation,
          child: const SplashBrandTitle(),
        ),
        const SizedBox(height: 12),
        _wrapEntrance(
          animation: subtitleAnimation,
          child: const SplashBrandSubtitle(),
        ),
      ],
    );
  }

  Widget _wrapEntrance({
    required Animation<double>? animation,
    required Widget child,
  }) {
    if (animation == null) return child;
    return StaggeredEntrance(animation: animation, child: child);
  }
}

class _SplashLogoImage extends StatelessWidget {
  const _SplashLogoImage();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Image.asset(
          SplashScreen.logoAsset,
          width: SplashScreen.logoSize,
          height: SplashScreen.logoSize,
          fit: BoxFit.contain,
          semanticLabel: 'ShootAndGlow',
        ),
      ),
    );
  }
}
