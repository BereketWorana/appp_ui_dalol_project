import 'package:flutter/material.dart';

/// Centralized palette — swap here later without touching widgets.
abstract final class AppColors {
  static const Color accent = Color(0xFFE3A93F);
  static const Color cream = Color(0xFFF4EEE0);
  static const Color darkText = Color(0xFF1C1710);
  static const Color success = Color(0xFF6FC29B);
  static const Color error = Color(0xFFE08361);

  // Dark surfaces
  static const Color darkBg = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF14101A);
  static const Color darkSurfaceAlt = Color(0xFF2A2130);
  static const Color darkToggleTrack = Color(0xFF1B1712);
  static const Color darkOnAccent = Color(0xFF15120E);

  // Light surfaces
  static const Color lightBg = Color(0xFFF3EEE4);
  static const Color lightSurface = Color(0xFFE8DDC9);
  static const Color lightWarm = Color(0xFFF3EEE4);

  // Glass overlays
  static const Color glassDarkFill = Color(0x1FFFFFFF); // ~12% white
  static const Color glassLightFill = Color(0x66FFFFFF); // ~40% white
  static const Color glassBorder = Color(0x40FFFFFF);
  static const Color glassBorderTop = Color(0x8CFFFFFF);
  static const Color glassBorderLight = Color(0xA6FFFFFF);
  static const Color glassBorderTopLight = Color(0xF2FFFFFF);
}
