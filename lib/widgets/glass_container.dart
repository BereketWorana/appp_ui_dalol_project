import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Liquid-glass frosted panel used across mockups (cards, buttons, nav, chips).
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius,
    this.padding,
    this.width,
    this.height,
    this.blurSigma = 20,
    this.onTap,
  });

  final Widget child;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final double blurSigma;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = borderRadius ?? AppRadii.cardBorder;

    final fill = isDark ? AppColors.glassDarkFill : AppColors.glassLightFill;
    final borderColor =
        isDark ? AppColors.glassBorder : AppColors.glassBorderLight;
    final topHighlight =
        isDark ? AppColors.glassBorderTop : AppColors.glassBorderTopLight;
    final shadow = isDark
        ? [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 32,
              offset: const Offset(0, 12),
            ),
          ]
        : [
            BoxShadow(
              color: const Color(0xFF503C1E).withValues(alpha: 0.12),
              blurRadius: 32,
              offset: const Offset(0, 12),
            ),
          ];

    Widget content = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: shadow,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: radius,
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: padding == null
                    ? child
                    : Padding(padding: padding!, child: child),
              ),
              // Top edge highlight (mockups use brighter border-top-color)
              Positioned(
                top: 0,
                left: 1,
                right: 1,
                child: IgnorePointer(
                  child: Container(
                    height: 1.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: radius.topLeft,
                      ),
                      gradient: LinearGradient(
                        colors: [
                          topHighlight.withValues(alpha: 0),
                          topHighlight,
                          topHighlight.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (onTap != null) {
      content = Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: content,
        ),
      );
    }

    return content;
  }
}
