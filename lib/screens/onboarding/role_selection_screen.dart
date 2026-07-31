import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../providers/onboarding_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 04 — Role Selection (`04-role-selection.html`) · REQ-AUTH-03
class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRole = ref.watch(selectedRoleProvider);
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);
    final faint = isDark
        ? Colors.white.withValues(alpha: 0.42)
        : AppColors.darkText.withValues(alpha: 0.4);

    final bottomPadding = MediaQuery.of(context).padding.bottom + 24;

    final String ctaLabel = switch (selectedRole) {
      'business' => 'Continue as Business',
      'creator' => 'Continue as Creator',
      _ => 'Continue as Consumer',
    };

    return Scaffold(
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      GlassBackButton(
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(AppRoutes.otpVerification);
                          }
                        },
                      ),
                      const SizedBox(height: 24),
                      const StepTag(label: 'Almost there'),
                      const SizedBox(height: 16),
                      Text.rich(
                        TextSpan(
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: onSurface,
                          ),
                          children: const [
                            TextSpan(text: 'How will you\nuse Habesha?'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Pick what fits best — you can add another role from Settings later.',
                        style: GoogleFonts.inter(
                          fontSize: 13.5,
                          height: 1.55,
                          color: dim,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Role Cards
                      _RoleCard(
                        roleId: 'consumer',
                        title: 'Consumer',
                        description:
                            'Browse videos, book hotels, restaurants & events, chat with businesses.',
                        icon: PhosphorIconsRegular.heart,
                        isSelected: selectedRole == 'consumer',
                        onTap: () => ref
                            .read(selectedRoleProvider.notifier)
                            .state = 'consumer',
                      ),
                      const SizedBox(height: 14),
                      _RoleCard(
                        roleId: 'business',
                        title: 'Business',
                        description:
                            'List your hotel, restaurant or tour. Manage bookings & get paid.',
                        icon: PhosphorIconsRegular.buildings,
                        badge: 'KYC REQUIRED',
                        isSelected: selectedRole == 'business',
                        onTap: () => ref
                            .read(selectedRoleProvider.notifier)
                            .state = 'business',
                      ),
                      const SizedBox(height: 14),
                      _RoleCard(
                        roleId: 'creator',
                        title: 'Creator',
                        description:
                            'Post videos, run ad campaigns, earn from views & partnerships.',
                        icon: PhosphorIconsRegular.videoCamera,
                        badge: 'PAYOUT SETUP',
                        isSelected: selectedRole == 'creator',
                        onTap: () => ref
                            .read(selectedRoleProvider.notifier)
                            .state = 'creator',
                      ),
                      const SizedBox(height: 18),

                      // Info hint
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            PhosphorIconsRegular.info,
                            size: 14,
                            color: faint,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Business and Creator accounts go through a quick verification step before you can publish.',
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                height: 1.5,
                                color: faint,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),

                      // CTA
                      GoldPillButton(
                        label: ctaLabel,
                        onPressed: () {
                          context.go(AppRoutes.personalProfileSetup);
                        },
                        trailing: const Icon(PhosphorIconsBold.arrowRight),
                      ),
                      const SizedBox(height: 16),

                      // Footer Note
                      Center(
                        child: Text.rich(
                          TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 11.5,
                              color: dim,
                            ),
                            children: [
                              const TextSpan(
                                  text: 'You can switch or add roles anytime in '),
                              TextSpan(
                                text: 'Settings',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accent,
                                ),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: bottomPadding),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.roleId,
    required this.title,
    required this.description,
    required this.icon,
    this.badge,
    required this.isSelected,
    required this.onTap,
  });

  final String roleId;
  final String title;
  final String description;
  final IconData icon;
  final String? badge;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);

    return ScaleOnTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected
                ? AppColors.accent
                : isDark
                    ? AppColors.glassBorder
                    : AppColors.glassBorderLight,
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.18),
                    blurRadius: 18,
                    spreadRadius: 1,
                  )
                ]
              : null,
        ),
        child: GlassContainer(
          borderRadius: BorderRadius.circular(22),
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  size: 26,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: 14),

              // Title, Desc, Badge
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.fraunces(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      description,
                      style: GoogleFonts.inter(
                        fontSize: 11.5,
                        height: 1.4,
                        color: dim,
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          badge!,
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.03 * 9,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // Checkbox circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.accent : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.accent
                        : isDark
                            ? Colors.white.withValues(alpha: 0.3)
                            : AppColors.darkText.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        PhosphorIconsBold.check,
                        size: 12,
                        color: AppColors.darkOnAccent,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
