import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Placeholder for Screen 17 Discover Home (`17 dicover home.HTML`) · REQ-DISC-01
class DiscoverHomeScreen extends StatelessWidget {
  const DiscoverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);

    return Scaffold(
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Center(
              child: GlassContainer(
                padding: const EdgeInsets.all(28),
                borderRadius: BorderRadius.circular(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const HabeshaMark(size: 48),
                    const SizedBox(height: 16),
                    Text(
                      'Discover Home',
                      style: GoogleFonts.fraunces(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Welcome to Habesha Hospitality! Discover flow will be built in upcoming screen batch.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        height: 1.5,
                        color: dim,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
