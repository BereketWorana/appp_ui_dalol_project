import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

class BookingsListScreen extends ConsumerWidget {
  const BookingsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                child: Row(
                  children: [
                    GlassBackButton(onPressed: () => context.pop()),
                    const SizedBox(width: 16),
                    Text(
                      'My Bookings',
                      style: GoogleFonts.fraunces(
                        fontStyle: FontStyle.italic,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  children: [
                    _bookingCard(
                      context: context,
                      title: 'Lucy Hotel Lalibela',
                      subtitle: 'Standard Room · 2 guests',
                      status: 'Upcoming',
                      statusColor: AppColors.success,
                      date1Title: 'CHECK-IN',
                      date1Val: 'Sep 12',
                      date1Sub: 'Friday · from 2 PM',
                      date2Title: 'CHECK-OUT',
                      date2Val: 'Sep 15',
                      date2Sub: 'Monday · by 11 AM',
                      bottomLeft: '3 nights · ETB 3,200/night',
                      bottomRight: 'ETB 11,360',
                      isDark: isDark,
                    ),
                    const SizedBox(height: 20),
                    _bookingCard(
                      context: context,
                      title: 'Ben Abeba Restaurant',
                      subtitle: 'Table for 4 · Dinner',
                      status: 'Past',
                      statusColor: onSurface.withValues(alpha: 0.5),
                      date1Title: 'DATE',
                      date1Val: 'Aug 24',
                      date1Sub: 'Sunday',
                      date2Title: 'TIME',
                      date2Val: '7:30 PM',
                      date2Sub: 'Confirmed',
                      bottomLeft: 'Reservation',
                      bottomRight: 'ETB 2,500',
                      isDark: isDark,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String status,
    required Color statusColor,
    required String date1Title,
    required String date1Val,
    required String date1Sub,
    required String date2Title,
    required String date2Val,
    required String date2Sub,
    required String bottomLeft,
    required String bottomRight,
    required bool isDark,
  }) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = onSurface.withValues(alpha: 0.6);
    final faint = onSurface.withValues(alpha: 0.42);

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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.fraunces(
                        fontStyle: FontStyle.italic,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: AppRadii.pillBorder,
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(fontSize: 12, color: dim),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            date1Title,
                            style: GoogleFonts.inter(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.05 * 9.5,
                              color: faint,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            date1Val,
                            style: GoogleFonts.fraunces(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                          ),
                          Text(
                            date1Sub,
                            style: GoogleFonts.inter(
                              fontSize: 10.5,
                              color: dim,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward, size: 16, color: faint),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            date2Title,
                            style: GoogleFonts.inter(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.05 * 9.5,
                              color: faint,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            date2Val,
                            style: GoogleFonts.fraunces(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                          ),
                          Text(
                            date2Sub,
                            style: GoogleFonts.inter(
                              fontSize: 10.5,
                              color: dim,
                            ),
                          ),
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
                Text(
                  bottomLeft,
                  style: GoogleFonts.inter(fontSize: 12, color: dim),
                ),
                Text(
                  bottomRight,
                  style: GoogleFonts.fraunces(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _notchedDivider(bool isDark) {
    final bg = isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF5F5F5);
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
                  children: List.generate(
                    count,
                    (_) => Container(
                      width: dashW,
                      height: 1,
                      margin: const EdgeInsets.only(right: gapW),
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.15),
                    ),
                  ),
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
}
