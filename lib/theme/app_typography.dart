import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography: Fraunces (display) + Inter (body).
abstract final class AppTypography {
  static TextTheme textTheme(Brightness brightness) {
    final onSurface =
        brightness == Brightness.dark ? AppColors.cream : AppColors.darkText;
    final muted = brightness == Brightness.dark
        ? AppColors.cream.withValues(alpha: 0.55)
        : AppColors.darkText.withValues(alpha: 0.5);

    final inter = GoogleFonts.interTextTheme().apply(
      bodyColor: onSurface,
      displayColor: onSurface,
    );
    final fraunces = GoogleFonts.fraunces(
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w600,
      color: onSurface,
    );

    return inter.copyWith(
      displayLarge: fraunces.copyWith(fontSize: 32, height: 1.15),
      displayMedium: fraunces.copyWith(fontSize: 28, height: 1.15),
      displaySmall: fraunces.copyWith(fontSize: 26, height: 1.15),
      headlineLarge: fraunces.copyWith(fontSize: 24, height: 1.2),
      headlineMedium: fraunces.copyWith(fontSize: 22, height: 1.2),
      headlineSmall: fraunces.copyWith(fontSize: 20, height: 1.2),
      titleLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: onSurface,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15.5,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: onSurface,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: onSurface,
        height: 1.55,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12.5,
        fontWeight: FontWeight.w400,
        color: muted,
        height: 1.4,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.06 * 10.5,
        color: onSurface,
      ),
    );
  }

  static TextStyle wordmark(Brightness brightness) {
    return GoogleFonts.fraunces(
      fontStyle: FontStyle.italic,
      fontSize: 26,
      fontWeight: FontWeight.w600,
      height: 1.15,
      color: brightness == Brightness.dark
          ? AppColors.cream
          : AppColors.darkText,
    );
  }

  static TextStyle tagline(Brightness brightness) {
    return GoogleFonts.inter(
      fontSize: 12.5,
      fontWeight: FontWeight.w400,
      color: brightness == Brightness.dark
          ? AppColors.cream.withValues(alpha: 0.55)
          : AppColors.darkText.withValues(alpha: 0.5),
    );
  }
}
