import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/theme.dart';
import 'motion.dart';

/// Gold frosted CTA pill from the mockups.
class GoldPillButton extends StatelessWidget {
  const GoldPillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? trailing;

  bool get _enabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    return ScaleOnTap(
      onTap: onPressed,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: _enabled ? 1 : 0.4,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.88),
            borderRadius: AppRadii.pillBorder,
            border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
            boxShadow: _enabled
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.35),
                      blurRadius: 26,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkOnAccent,
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                IconTheme(
                  data: const IconThemeData(
                    color: AppColors.darkOnAccent,
                    size: 16,
                  ),
                  child: trailing!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
