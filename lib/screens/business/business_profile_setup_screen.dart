import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../providers/business_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 07 — Business Profile Setup (`07-business-profile-setup.html`) · REQ-USER-02
class BusinessProfileSetupScreen extends ConsumerStatefulWidget {
  const BusinessProfileSetupScreen({super.key});

  @override
  ConsumerState<BusinessProfileSetupScreen> createState() =>
      _BusinessProfileSetupScreenState();
}

class _BusinessProfileSetupScreenState
    extends ConsumerState<BusinessProfileSetupScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late final TextEditingController _locationController;

  @override
  void initState() {
    super.initState();
    final bizState = ref.read(businessProfileProvider);
    _nameController = TextEditingController(text: bizState.businessName);
    _descController = TextEditingController(text: bizState.description);
    _locationController = TextEditingController(text: bizState.location);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _finish() {
    ref
        .read(businessProfileProvider.notifier)
        .setBusinessName(_nameController.text);
    ref
        .read(businessProfileProvider.notifier)
        .setDescription(_descController.text);
    ref
        .read(businessProfileProvider.notifier)
        .setLocation(_locationController.text);

    context.go(AppRoutes.discoverHome);
  }

  @override
  Widget build(BuildContext context) {
    final bizState = ref.watch(businessProfileProvider);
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

    const categories = ['Hotel', 'Restaurant', 'Cafe', 'Events', 'Tours'];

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
                              context.go(AppRoutes.businessKycUpload);
                            }
                          },
                        ),
                        const SizedBox(height: 22),
                        const StepTag(label: 'Verified · Set up listing'),
                        const SizedBox(height: 16),
                        Text.rich(
                          TextSpan(
                            style: GoogleFonts.fraunces(
                              fontStyle: FontStyle.italic,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                              color: onSurface,
                            ),
                            children: const [
                              TextSpan(
                                  text: 'Tell guests\nabout your business'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'This appears on your public profile — guests see it before they book.',
                          style: GoogleFonts.inter(
                            fontSize: 13.5,
                            height: 1.55,
                            color: dim,
                          ),
                        ),
                        const SizedBox(height: 22),

                        // Cover photo + logo circle block
                        SizedBox(
                          height: 140,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              // Cover background
                              Container(
                                height: 120,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.accent.withValues(alpha: 0.35),
                                      const Color(0xFF3C2814)
                                          .withValues(alpha: 0.5),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black
                                            .withValues(alpha: 0.28),
                                        border: Border.all(
                                          color: Colors.white
                                              .withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: const Icon(
                                        PhosphorIconsRegular.camera,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Add cover photo',
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.cream,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Logo circle
                              Positioned(
                                left: 18,
                                bottom: 0,
                                child: Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    color: isDark
                                        ? const Color(0xFF14100A)
                                        : AppColors.accent
                                            .withValues(alpha: 0.25),
                                    border: Border.all(
                                      color: isDark
                                          ? AppColors.darkBg
                                          : AppColors.lightBg,
                                      width: 3,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      PhosphorIconsRegular.buildings,
                                      size: 26,
                                      color: AppColors.accent,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Business name
                        _FieldLabel(label: 'Business name', faint: faint),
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
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                            cursorColor: AppColors.accent,
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: 'e.g. Lucy Hotel Lalibela',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: onSurface.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Category chips
                        _FieldLabel(label: 'Category', faint: faint),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: categories.map((cat) {
                            final isSelected = bizState.category == cat;
                            return ScaleOnTap(
                              onTap: () => ref
                                  .read(businessProfileProvider.notifier)
                                  .setCategory(cat),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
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
                                  borderRadius: BorderRadius.circular(100),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 9,
                                  ),
                                  child: Text(
                                    cat,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: onSurface,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 18),

                        // Description
                        _FieldLabel(label: 'Description', faint: faint),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              TextField(
                                controller: _descController,
                                maxLines: 3,
                                maxLength: 300,
                                onChanged: (val) => ref
                                    .read(businessProfileProvider.notifier)
                                    .setDescription(val),
                                style: GoogleFonts.inter(
                                  fontSize: 13.5,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                  color: onSurface,
                                ),
                                cursorColor: AppColors.accent,
                                decoration: InputDecoration(
                                  counterText: '',
                                  isDense: true,
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.zero,
                                  hintText: 'What makes your place special?',
                                  hintStyle: GoogleFonts.inter(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                    color: onSurface.withValues(alpha: 0.35),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_descController.text.length} / 300',
                                style: GoogleFonts.inter(
                                  fontSize: 10.5,
                                  color: faint,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Location
                        _FieldLabel(label: 'Location', faint: faint),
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
                                  controller: _locationController,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                    hintText: 'e.g. Lalibela, Amhara',
                                    hintStyle: GoogleFonts.inter(
                                      fontSize: 14,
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
                        const SizedBox(height: 18),

                        // Opening hours
                        _FieldLabel(label: 'Opening hours', faint: faint),
                        const SizedBox(height: 10),
                        ...bizState.openingHours.asMap().entries.map((entry) {
                          final idx = entry.key;
                          final hour = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: GlassContainer(
                              borderRadius: BorderRadius.circular(14),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 13,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 70,
                                    child: Text(
                                      hour.dayRange,
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: onSurface,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      hour.timeRange,
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5,
                                        color: dim,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => ref
                                        .read(
                                            businessProfileProvider.notifier)
                                        .toggleOpeningHour(idx),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 150),
                                      width: 36,
                                      height: 20,
                                      padding: const EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        color: hour.isOpen
                                            ? AppColors.accent
                                            : isDark
                                                ? Colors.white
                                                    .withValues(alpha: 0.15)
                                                : AppColors.darkText
                                                    .withValues(alpha: 0.15),
                                      ),
                                      alignment: hour.isOpen
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        width: 16,
                                        height: 16,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 24),

                        // CTA
                        GoldPillButton(
                          label: 'Continue to Listings',
                          onPressed: _finish,
                          trailing: const Icon(PhosphorIconsBold.arrowRight),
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
