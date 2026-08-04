import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../providers/profile_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 05 — Personal Profile Setup (`05-personal-profile-setup.html`) · REQ-USER-01
class PersonalProfileSetupScreen extends ConsumerStatefulWidget {
  const PersonalProfileSetupScreen({super.key});

  @override
  ConsumerState<PersonalProfileSetupScreen> createState() =>
      _PersonalProfileSetupScreenState();
}

class _PersonalProfileSetupScreenState
    extends ConsumerState<PersonalProfileSetupScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _dayController;
  late final TextEditingController _monthController;
  late final TextEditingController _yearController;
  late final TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(personalProfileProvider);
    _nameController = TextEditingController(text: state.fullName);
    _usernameController = TextEditingController(text: state.username);
    _dayController = TextEditingController(text: state.day);
    _monthController = TextEditingController(text: state.month);
    _yearController = TextEditingController(text: state.year);
    _cityController = TextEditingController(text: state.city);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _finish() {
    ref.read(personalProfileProvider.notifier).setFullName(_nameController.text);
    ref.read(personalProfileProvider.notifier).setUsername(_usernameController.text);
    ref.read(personalProfileProvider.notifier).setDob(
          _dayController.text,
          _monthController.text,
          _yearController.text,
        );
    ref.read(personalProfileProvider.notifier).setCity(_cityController.text);
    context.go(AppRoutes.discoverHome);
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(personalProfileProvider);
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

    return Scaffold(
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: true,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        GlassBackButton(
                          onPressed: () {
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.go(AppRoutes.roleSelection);
                            }
                          },
                        ),
                        const SizedBox(height: 22),
                        const StepTag(label: 'Final step'),
                        const SizedBox(height: 16),
                        Text(
                          'Set up your profile',
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Just the basics — you can add more anytime from Settings.',
                          style: GoogleFonts.inter(
                            fontSize: 13.5,
                            height: 1.55,
                            color: dim,
                          ),
                        ),
                        const SizedBox(height: 26),

                        // Avatar Row
                        Center(
                          child: Stack(
                            children: [
                              Container(
                                width: 92,
                                height: 92,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.accent,
                                      Color(0xFFC47F2A)
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.white.withValues(alpha: 0.3)
                                        : AppColors.darkText
                                            .withValues(alpha: 0.15),
                                    width: 2,
                                  ),
                                ),
                                alignment: Alignment.center,
                                clipBehavior: Clip.hardEdge,
                                child: profileState.avatarPath != null
                                    ? Image.asset(profileState.avatarPath!, fit: BoxFit.cover, errorBuilder: (_, _, _) => _initialsFallback('SB'))
                                    : _initialsFallback('SB'),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: ScaleOnTap(
                                  onTap: () {},
                                  child: GlassContainer(
                                    width: 32,
                                    height: 32,
                                    borderRadius: BorderRadius.circular(100),
                                    child: Center(
                                      child: Icon(
                                        PhosphorIconsRegular.pencilSimple,
                                        size: 15,
                                        color: onSurface,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Full name
                        _FieldLabel(label: 'Full name', faint: faint),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: TextField(
                            controller: _nameController,
                            style: GoogleFonts.inter(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                            cursorColor: AppColors.accent,
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: 'e.g. Selam Bekele',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: onSurface.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Username
                        _FieldLabel(label: 'Username', faint: faint),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: TextField(
                            controller: _usernameController,
                            style: GoogleFonts.inter(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                            cursorColor: AppColors.accent,
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: '@selam',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: onSurface.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Date of birth
                        _FieldLabel(label: 'Date of birth', faint: faint),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 28,
                                child: TextField(
                                  controller: _dayController,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    hintText: 'DD',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                              Text(
                                '/',
                                style: GoogleFonts.inter(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: onSurface.withValues(alpha: 0.35),
                                ),
                              ),
                              SizedBox(
                                width: 32,
                                child: TextField(
                                  controller: _monthController,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    hintText: 'MM',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                              Text(
                                '/',
                                style: GoogleFonts.inter(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: onSurface.withValues(alpha: 0.35),
                                ),
                              ),
                              SizedBox(
                                width: 50,
                                child: TextField(
                                  controller: _yearController,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  decoration: const InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    hintText: 'YYYY',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Gender
                        Row(
                          children: [
                            _FieldLabel(label: 'Gender', faint: faint),
                            const SizedBox(width: 4),
                            Text(
                              '(optional)',
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                color: faint,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _GenderChip(
                              label: 'Female',
                              isSelected: profileState.gender == 'Female',
                              onTap: () => ref
                                  .read(personalProfileProvider.notifier)
                                  .setGender('Female'),
                            ),
                            const SizedBox(width: 8),
                            _GenderChip(
                              label: 'Male',
                              isSelected: profileState.gender == 'Male',
                              onTap: () => ref
                                  .read(personalProfileProvider.notifier)
                                  .setGender('Male'),
                            ),
                            const SizedBox(width: 8),
                            _GenderChip(
                              label: 'Skip',
                              isSelected: profileState.gender == 'Skip',
                              onTap: () => ref
                                  .read(personalProfileProvider.notifier)
                                  .setGender('Skip'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // City
                        _FieldLabel(label: 'City', faint: faint),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _cityController,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                    hintText: 'e.g. Addis Ababa',
                                    hintStyle: GoogleFonts.inter(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          onSurface.withValues(alpha: 0.35),
                                    ),
                                  ),
                                ),
                              ),
                              Icon(
                                PhosphorIconsRegular.mapPin,
                                size: 16,
                                color: onSurface.withValues(alpha: 0.4),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),

                        // CTA
                        GoldPillButton(
                          label: 'Finish Setup',
                          onPressed: _finish,
                          trailing: const Icon(PhosphorIconsBold.arrowRight),
                        ),
                        const SizedBox(height: 14),

                        // Skip Note
                        Center(
                          child: GestureDetector(
                            onTap: () => context.go(AppRoutes.discoverHome),
                            child: Text.rich(
                              TextSpan(
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: dim,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Skip for now',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  const TextSpan(text: ' — set up later'),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: bottomPadding),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _initialsFallback(String initials) {
    return Center(
      child: Text(
        initials,
        style: GoogleFonts.fraunces(
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: AppColors.darkOnAccent,
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label, required this.faint});
  final String label;
  final Color faint;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.06 * 11.5,
        color: faint,
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  const _GenderChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);

    return Expanded(
      child: ScaleOnTap(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected
                  ? AppColors.accent
                  : isDark
                      ? AppColors.glassBorder
                      : AppColors.glassBorderLight,
              width: isSelected ? 1.5 : 1.0,
            ),
          ),
          child: GlassContainer(
            borderRadius: BorderRadius.circular(14),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? onSurface : dim,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
