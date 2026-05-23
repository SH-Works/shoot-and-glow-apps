import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';

/// Fade + slide-up entrance driven by [animation] from [SplashPage].
class StaggeredEntrance extends StatelessWidget {
  const StaggeredEntrance({
    super.key,
    required this.animation,
    required this.child,
    this.slideOffset = const Offset(0, 0.12),
  });

  final Animation<double> animation;
  final Widget child;
  final Offset slideOffset;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: slideOffset,
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}

/// Display title: ABeeZee with gradient on "Glow".
class SplashBrandTitle extends StatelessWidget {
  const SplashBrandTitle({super.key});

  static const _titleSize = 36.0;

  @override
  Widget build(BuildContext context) {
    final shootStyle = AppFonts.aBeeZee(
      fontSize: _titleSize,
      fontWeight: FontWeight.w700,
      height: 1.15,
      letterSpacing: 0.3,
      color: AppColors.primaryDark,
    );

    final ampStyle = AppFonts.aBeeZee(
      fontSize: _titleSize,
      fontWeight: FontWeight.w600,
      height: 1.15,
      color: AppColors.primary,
    );

    final glowBaseStyle = AppFonts.aBeeZee(
      fontSize: _titleSize,
      fontWeight: FontWeight.w700,
      height: 1.15,
      letterSpacing: 0.3,
      color: Colors.white,
    );

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: 'Shoot ', style: shootStyle),
          TextSpan(text: '& ', style: ampStyle),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ).createShader(bounds),
              child: Text('Glow', style: glowBaseStyle),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

/// Uppercase tracked subtitle.
class SplashBrandSubtitle extends StatelessWidget {
  const SplashBrandSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'MAKEUP & PHOTOGRAPHY',
      style: AppFonts.aBeeZee(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 2.2,
        color: AppColors.textSecondary,
      ),
      textAlign: TextAlign.center,
    );
  }
}
