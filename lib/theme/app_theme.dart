import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Single source of truth for ThemeData / ColorScheme (light + dark).
abstract final class AppTheme {
  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.accent,
      onPrimary: isDark ? AppColors.darkOnAccent : AppColors.darkText,
      secondary: AppColors.success,
      onSecondary: AppColors.darkText,
      error: AppColors.error,
      onError: AppColors.cream,
      surface: isDark ? AppColors.darkSurface : AppColors.lightBg,
      onSurface: isDark ? AppColors.cream : AppColors.darkText,
      surfaceContainerHighest:
          isDark ? AppColors.darkSurfaceAlt : AppColors.lightSurface,
      outline: isDark
          ? AppColors.cream.withValues(alpha: 0.22)
          : AppColors.darkText.withValues(alpha: 0.15),
    );

    final textTheme = AppTypography.textTheme(brightness);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor:
          isDark ? AppColors.darkBg : AppColors.lightBg,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle:
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        foregroundColor: scheme.onSurface,
        titleTextStyle: textTheme.titleLarge,
      ),
      dividerColor: scheme.outline,
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
