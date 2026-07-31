import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/app_localizations.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 01 — Splash / launch (`01-splash.html`).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeIn;
  late final Animation<double> _scaleIn;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _scaleIn = Tween<double>(begin: 0.92, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
    );
    _fadeController.forward();

    Future<void>.delayed(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      context.go(AppRoutes.phoneEntry);
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    final overlay = isDark
        ? SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
          )
        : SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
          );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Scaffold(
        body: AmbientGradientBackground(
          child: SafeArea(
            child: FadeTransition(
              opacity: _fadeIn,
              child: ScaleTransition(
                scale: _scaleIn,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _PulsingMark(pulse: _pulseController),
                        const SizedBox(height: 28),
                        const _TiletRow(),
                        const SizedBox(height: 16),
                        Text(
                          l10n.appNameLine1,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                            color: brightness == Brightness.dark
                                ? AppColors.cream
                                : AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.appNameLine2.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 4,
                            color: brightness == Brightness.dark
                                ? AppColors.cream.withValues(alpha: 0.55)
                                : AppColors.darkText.withValues(alpha: 0.5),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Flag-stripe divider (green · gold · red)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _Stripe(color: const Color(0xFF00843D), width: 28),
                            const SizedBox(width: 3),
                            _Stripe(color: AppColors.accent, width: 28),
                            const SizedBox(width: 3),
                            _Stripe(color: const Color(0xFFDA291C), width: 28),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.tagline.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.6,
                            color: brightness == Brightness.dark
                                ? AppColors.cream.withValues(alpha: 0.45)
                                : AppColors.darkText.withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                    const Positioned(
                      bottom: 42,
                      child: LoaderDots(),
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

class _Stripe extends StatelessWidget {
  const _Stripe({required this.color, required this.width});

  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 2,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _PulsingMark extends StatelessWidget {
  const _PulsingMark({required this.pulse});

  final AnimationController pulse;

  static const double _size = 132;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ringColor = isDark
        ? Colors.white.withValues(alpha: 0.25)
        : AppColors.darkText.withValues(alpha: 0.15);

    return SizedBox(
      width: _size,
      height: _size,
      child: AnimatedBuilder(
        animation: pulse,
        builder: (context, child) {
          final t = pulse.value;
          final scale = 0.94 + 0.08 * t;
          final opacity = 0.15 + 0.25 * t;

          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity * 0.6,
                  child: Container(
                    width: _size + 56,
                    height: _size + 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32 + 14),
                      border: Border.all(color: ringColor, width: 1.5),
                    ),
                  ),
                ),
              ),
              Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: Container(
                    width: _size + 28,
                    height: _size + 28,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32 + 7),
                      border: Border.all(color: ringColor, width: 1.5),
                    ),
                  ),
                ),
              ),
              child!,
            ],
          );
        },
        child: GlassContainer(
          width: _size,
          height: _size,
          borderRadius: AppRadii.markBorder,
          padding: const EdgeInsets.all(14),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: ColoredBox(
              color: Colors.white,
              // Crop to the emblem (top of the asset); wordmark lives below.
              child: Image.asset(
                'assets/brand/ethiopian_airlines_logo.png',
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.92),
                semanticLabel: 'Ethiopian Airlines',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TiletRow extends StatelessWidget {
  const _TiletRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final opacity = i.isOdd ? 0.4 : 0.9;
        return Padding(
          padding: EdgeInsets.only(left: i == 0 ? 0 : 6),
          child: Transform.rotate(
            angle: 0.785398, // 45°
            child: Opacity(
              opacity: opacity,
              child: Container(
                width: 5,
                height: 5,
                color: AppColors.accent,
              ),
            ),
          ),
        );
      }),
    );
  }
}
