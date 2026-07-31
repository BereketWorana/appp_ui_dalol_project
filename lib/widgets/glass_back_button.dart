import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../theme/theme.dart';
import 'glass_container.dart';
import 'motion.dart';

/// Circular glass back chevron used on onboarding screens.
class GlassBackButton extends StatelessWidget {
  const GlassBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;

    return ScaleOnTap(
      onTap: onPressed,
      child: GlassContainer(
        width: 38,
        height: 38,
        borderRadius: BorderRadius.circular(AppRadii.avatar),
        child: Center(
          child: Icon(
            PhosphorIconsBold.arrowLeft,
            size: 15,
            color: color,
          ),
        ),
      ),
    );
  }
}
