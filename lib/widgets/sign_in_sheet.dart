import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/auth_provider.dart';
import '../router/app_router.dart';
import '../theme/theme.dart';
import 'glass_container.dart';
import 'pill_button.dart';

/// Show the sign-in/sign-up bottom sheet.
///
/// [redirectTo] — route to navigate to after auth completes.
/// Pass null to fall back to [AppRoutes.discoverHome].
///
/// The sheet is dismissible; once dismissed it is the caller's
/// responsibility not to re-show it automatically this session.
void showSignInSheet(
  BuildContext context,
  WidgetRef ref, {
  String? redirectTo,
}) {
  // Store where to go after auth, then mark state as signingIn.
  ref.read(redirectAfterAuthProvider.notifier).state = redirectTo;

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) => _SignInSheet(redirectTo: redirectTo),
  );
}

class _SignInSheet extends ConsumerWidget {
  const _SignInSheet({this.redirectTo});

  final String? redirectTo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Padding(
      // Keeps the sheet above the keyboard if it ever appears.
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: GlassContainer(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.cardLg),
        ),
        padding: EdgeInsets.fromLTRB(
          28,
          20,
          28,
          MediaQuery.of(context).padding.bottom + 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            const SizedBox(height: 24),

            // Logo mark — small diamond cluster
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                final opacity = i == 1 ? 1.0 : 0.45;
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 5),
                  child: Transform.rotate(
                    angle: 0.785398,
                    child: Opacity(
                      opacity: opacity,
                      child: Container(
                        width: 7,
                        height: 7,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 18),

            // Headline
            Text(
              'Join Habesha Hospitality',
              textAlign: TextAlign.center,
              style: GoogleFonts.fraunces(
                fontStyle: FontStyle.italic,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                height: 1.2,
                color: isDark ? AppColors.cream : AppColors.darkText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Sign in to book hotels, order food,\nget event tickets, and more.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13.5,
                height: 1.55,
                color: onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 28),

            // Primary CTA
            GoldPillButton(
              label: 'Sign in / Sign up',
              trailing: const Icon(Icons.arrow_forward),
              onPressed: () {
                context.pop(); // close sheet
                // redirectAfterAuth is already stored; just navigate
                // to phone entry to start the sign-in flow.
                context.push(AppRoutes.phoneEntry);
              },
            ),
            const SizedBox(height: 14),

            // Dismiss
            GestureDetector(
              onTap: () => context.pop(),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  'Not now',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
