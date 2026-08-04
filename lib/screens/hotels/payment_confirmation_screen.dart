import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 12 — Payment Confirmation (`12-payment-confirmation.html`).
/// Destination after BookingCheckoutScreen → "Pay & Confirm".
class PaymentConfirmationScreen extends ConsumerStatefulWidget {
  const PaymentConfirmationScreen({super.key});

  @override
  ConsumerState<PaymentConfirmationScreen> createState() =>
      _PaymentConfirmationScreenState();
}

class _PaymentConfirmationScreenState
    extends ConsumerState<PaymentConfirmationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulse;
  bool _copied = false;

  static const _ref = 'HH-291047';

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
    _pulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // Green-tinted background to signal success state (matches mockup)
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: const Alignment(0, -1),
            end: const Alignment(0, 1),
            colors: isDark
                ? const [Color(0xFF14201A), Color(0xFF0D1410)]
                : const [Color(0xFFEDF5F0), Color(0xFFE0EDE5)],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Ambient blobs
            _blob(const Alignment(0, -0.6), AppColors.success, 200,
                alpha: isDark ? 0.35 : 0.45),
            _blob(const Alignment(0.7, 0.3), AppColors.accent, 160,
                alpha: isDark ? 0.22 : 0.35),
            _blob(const Alignment(-0.6, 0.7), const Color(0xFF785ADC), 140,
                alpha: isDark ? 0.18 : 0.25),
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 24, right: 24, top: 0,
                  bottom: MediaQuery.of(context).padding.bottom + 32,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 52),
                    _successMark(),
                    const SizedBox(height: 22),
                    _refPill(context),
                    const SizedBox(height: 28),
                    _ticketCard(context),
                    const SizedBox(height: 22),
                    _nextStepsCard(context),
                    const SizedBox(height: 22),
                    _actionButtons(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Ambient blob helper ───────────────────────────────────────────────────

  Widget _blob(Alignment alignment, Color color, double radius,
      {double alpha = 0.35}) {
    return Align(
      alignment: alignment,
      child: IgnorePointer(
        child: Container(
          width: radius * 2,
          height: radius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              color.withValues(alpha: alpha),
              color.withValues(alpha: 0),
            ]),
          ),
        ),
      ),
    );
  }

  // ── Animated success mark ─────────────────────────────────────────────────

  Widget _successMark() {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: AnimatedBuilder(
            animation: _pulse,
            builder: (context, child) {
              final t = _pulse.value;
              return Stack(
                alignment: Alignment.center,
                children: [
                  // Outer pulsing ring
                  Opacity(
                    opacity: (1 - t) * 0.5,
                    child: Transform.scale(
                      scale: 1.0 + t * 0.55,
                      child: Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.success.withValues(alpha: 0.4),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Inner pulsing ring (offset phase)
                  Opacity(
                    opacity: (1 - ((t + 0.3) % 1.0)) * 0.4,
                    child: Transform.scale(
                      scale: 1.0 + ((t + 0.3) % 1.0) * 0.4,
                      child: Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.success.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  child!,
                ],
              );
            },
            child: Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF86D4A9), AppColors.success, Color(0xFF4FA57E)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.success.withValues(alpha: 0.5),
                    blurRadius: 28,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(Icons.check_rounded,
                  color: AppColors.darkOnAccent, size: 30),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'BOOKING CONFIRMED',
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.08 * 11,
            color: AppColors.success,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "You're all set,\nSelam!",
          textAlign: TextAlign.center,
          style: GoogleFonts.fraunces(
            fontStyle: FontStyle.italic,
            fontSize: 24,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'A confirmation has been sent to your email.\nThe hotel will reach you within 2 hours.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 13,
            height: 1.55,
            color: onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  // ── Booking reference pill ────────────────────────────────────────────────

  Widget _refPill(BuildContext context) {
    return GlassContainer(
      borderRadius: AppRadii.pillBorder,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BOOKING REF',
                style: GoogleFonts.inter(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.06 * 9.5,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.42),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _ref,
                style: GoogleFonts.fraunces(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.04 * 18,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: () async {
              await Clipboard.setData(const ClipboardData(text: _ref));
              setState(() => _copied = true);
              await Future<void>.delayed(const Duration(seconds: 2));
              if (mounted) setState(() => _copied = false);
            },
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _copied
                  ? Icon(Icons.check_rounded,
                      key: const ValueKey('check'),
                      size: 16,
                      color: AppColors.success)
                  : Icon(Icons.copy_outlined,
                      key: const ValueKey('copy'),
                      size: 14,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.5)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Ticket card ───────────────────────────────────────────────────────────

  Widget _ticketCard(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = onSurface.withValues(alpha: 0.6);
    final faint = onSurface.withValues(alpha: 0.42);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GlassContainer(
      borderRadius: BorderRadius.circular(AppRadii.cardLg),
      child: Column(
        children: [
          // Top half
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lucy Hotel Lalibela',
                  style: GoogleFonts.fraunces(
                    fontStyle: FontStyle.italic,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text('Standard Room · 2 guests',
                    style: GoogleFonts.inter(fontSize: 12, color: dim)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    // Check-in
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CHECK-IN',
                              style: GoogleFonts.inter(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.05 * 9.5,
                                  color: faint)),
                          const SizedBox(height: 3),
                          Text('Sep 12',
                              style: GoogleFonts.fraunces(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: onSurface)),
                          Text('Friday · from 2 PM',
                              style: GoogleFonts.inter(
                                  fontSize: 10.5, color: dim)),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward,
                        size: 16, color: faint),
                    // Check-out
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('CHECK-OUT',
                              style: GoogleFonts.inter(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.05 * 9.5,
                                  color: faint)),
                          const SizedBox(height: 3),
                          Text('Sep 15',
                              style: GoogleFonts.fraunces(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: onSurface)),
                          Text('Monday · by 11 AM',
                              style: GoogleFonts.inter(
                                  fontSize: 10.5, color: dim)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Notched divider
          _notchedDivider(isDark),
          // Bottom half
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('3 nights · ETB 3,200/night',
                    style: GoogleFonts.inter(fontSize: 12, color: dim)),
                Text('ETB 11,360',
                    style: GoogleFonts.fraunces(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accent)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _notchedDivider(bool isDark) {
    final bg = isDark ? const Color(0xFF14201A) : const Color(0xFFEDF5F0);
    return SizedBox(
      height: 20,
      child: Row(
        children: [
          // Left notch
          Container(
            width: 10,
            height: 20,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(10),
              ),
            ),
          ),
          // Dashed line
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const dashW = 6.0;
                const gapW = 4.0;
                final count = (constraints.maxWidth / (dashW + gapW)).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(count, (_) => Container(
                    width: dashW,
                    height: 1,
                    margin: const EdgeInsets.only(right: gapW),
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.15),
                  )),
                );
              },
            ),
          ),
          // Right notch
          Container(
            width: 10,
            height: 20,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Next steps card ───────────────────────────────────────────────────────

  Widget _nextStepsCard(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = onSurface.withValues(alpha: 0.6);

    return GlassContainer(
      borderRadius: BorderRadius.circular(AppRadii.card),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What happens next',
              style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: onSurface)),
          const SizedBox(height: 12),
          _nextStep('1', 'Hotel contacts you',
              'Within 2 hours to confirm your room assignment', dim),
          const SizedBox(height: 10),
          _nextStep('2', 'Payment held securely',
              'Released to hotel 48 h after check-in', dim),
          const SizedBox(height: 10),
          _nextStep('3', 'Leave a review',
              'After checkout, share your experience to help other travellers',
              dim),
        ],
      ),
    );
  }

  Widget _nextStep(String num, String title, String sub, Color dim) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent.withValues(alpha: 0.16),
          ),
          child: Center(
            child: Text(num,
                style: GoogleFonts.inter(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: onSurface)),
              const SizedBox(height: 1),
              Text(sub,
                  style: GoogleFonts.inter(fontSize: 10.5, color: dim)),
            ],
          ),
        ),
      ],
    );
  }

  // ── Action buttons ────────────────────────────────────────────────────────

  Widget _actionButtons(BuildContext context) {
    return Column(
      children: [
        GoldPillButton(
          label: 'Back to Discover',
          trailing: const Icon(Icons.explore_outlined, size: 16),
          onPressed: () => context.go(AppRoutes.discoverHome),
        ),
        const SizedBox(height: 10),
        GlassContainer(
          borderRadius: AppRadii.pillBorder,
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.receipt_long_outlined,
                    size: 15,
                    color: Theme.of(context).colorScheme.onSurface),
                const SizedBox(width: 8),
                Text(
                  'View booking details',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
