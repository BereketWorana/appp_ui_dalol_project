import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

class ProfileViewScreen extends StatelessWidget {
  const ProfileViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                      'Profile',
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  children: [
                    // Hero Header
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.accent.withValues(alpha: 0.1),
                              border: Border.all(
                                color: AppColors.accent,
                                width: 2,
                              ),
                              image: const DecorationImage(
                                image: AssetImage('assets/images/user1.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Selamawit',
                            style: GoogleFonts.fraunces(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Addis Ababa, Ethiopia',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                          const SizedBox(height: 20),
                          GoldPillButton(
                            label: 'Edit Profile',
                            trailing: const Icon(Icons.edit_outlined, size: 16),
                            onPressed: () => context.push('/profile-setup'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Settings Rows
                    Text(
                      'SETTINGS',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.08 * 11,
                        color: onSurface.withValues(alpha: 0.42),
                      ),
                    ),
                    const SizedBox(height: 12),

                    _settingsRow(
                      context: context,
                      icon: Icons.person_outline,
                      title: 'Account Settings',
                      subtitle: 'Privacy, security, email',
                    ),
                    const SizedBox(height: 12),
                    _settingsRow(
                      context: context,
                      icon: Icons.payment_outlined,
                      title: 'Payment Methods',
                      subtitle: 'Telebirr, CBE Birr, cards',
                    ),
                    const SizedBox(height: 12),
                    _settingsRow(
                      context: context,
                      icon: Icons.language_outlined,
                      title: 'Language',
                      subtitle: 'English (US)',
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _settingsRow({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '$title coming soon',
              style: GoogleFonts.inter(fontSize: 12),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: GlassContainer(
        borderRadius: BorderRadius.circular(AppRadii.card),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.accent, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: onSurface.withValues(alpha: 0.3),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
