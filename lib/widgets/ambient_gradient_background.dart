import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Ambient radial gradient backdrop shared by onboarding / splash screens.
class AmbientGradientBackground extends StatelessWidget {
  const AmbientGradientBackground({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: const Alignment(-0.6, -1),
          end: const Alignment(0.4, 1),
          colors: isDark
              ? const [AppColors.darkSurfaceAlt, AppColors.darkSurface]
              : const [AppColors.lightWarm, AppColors.lightSurface],
          stops: const [0.0, 0.75],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _Blob(
            alignment: const Alignment(-0.5, -0.7),
            color: isDark
                ? const Color(0x80FFB45A)
                : const Color(0xBFFCCD91),
            radius: 180,
          ),
          _Blob(
            alignment: const Alignment(0.6, -0.4),
            color: isDark
                ? const Color(0x66785ADC)
                : const Color(0x80A591FF),
            radius: 160,
          ),
          _Blob(
            alignment: const Alignment(0, 0.7),
            color: isDark
                ? const Color(0x593CB48C)
                : const Color(0x807DDCA0),
            radius: 200,
          ),
          ?child,
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    required this.alignment,
    required this.color,
    required this.radius,
  });

  final Alignment alignment;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: IgnorePointer(
        child: Container(
          width: radius * 2,
          height: radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color, color.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}
