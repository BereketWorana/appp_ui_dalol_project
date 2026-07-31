import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../providers/business_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 06 — Business KYC Upload (`06-business-kyc-upload.html`) · REQ-USER-02
class BusinessKycUploadScreen extends ConsumerStatefulWidget {
  const BusinessKycUploadScreen({super.key});

  @override
  ConsumerState<BusinessKycUploadScreen> createState() =>
      _BusinessKycUploadScreenState();
}

class _BusinessKycUploadScreenState
    extends ConsumerState<BusinessKycUploadScreen> {
  late final TextEditingController _tinController;

  @override
  void initState() {
    super.initState();
    final kycState = ref.read(businessKycProvider);
    _tinController = TextEditingController(text: kycState.tinNumber);
  }

  @override
  void dispose() {
    _tinController.dispose();
    super.dispose();
  }

  void _submit() {
    ref.read(businessKycProvider.notifier).setTinNumber(_tinController.text);
    ref.read(businessKycProvider.notifier).submit();
    context.go(AppRoutes.businessProfileSetup);
  }

  @override
  Widget build(BuildContext context) {
    final kycState = ref.watch(businessKycProvider);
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
                        const StepTag(label: 'Business verification'),
                        const SizedBox(height: 16),
                        Text(
                          'Verify your business',
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Upload these two documents so guests can see your verified badge. Reviewed within 24–48 hours.',
                          style: GoogleFonts.inter(
                            fontSize: 13.5,
                            height: 1.55,
                            color: dim,
                          ),
                        ),
                        const SizedBox(height: 22),

                        // Business TIN number
                        Text(
                          'BUSINESS TIN NUMBER',
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.06 * 11.5,
                            color: faint,
                          ),
                        ),
                        const SizedBox(height: 10),
                        GlassContainer(
                          borderRadius: AppRadii.cardSmBorder,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: TextField(
                            controller: _tinController,
                            onChanged: (val) => ref
                                .read(businessKycProvider.notifier)
                                .setTinNumber(val),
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
                              hintText: 'e.g. 0012345678',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: onSurface.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Doc 1: Business Registration Certificate (Done)
                        _KycDocCard(
                          title: 'Business registration certificate',
                          subtitle: kycState.regCertStatus == DocUploadStatus.done
                              ? '${kycState.regCertFileName} · Uploaded'
                              : 'PDF, JPG or PNG · Max 10MB',
                          isDone: kycState.regCertStatus == DocUploadStatus.done,
                          onActionTap: () {},
                        ),
                        const SizedBox(height: 14),

                        // Doc 2: TIN Certificate (Toggleable)
                        _KycDocCard(
                          title: 'Tax Identification Number (TIN) certificate',
                          subtitle: kycState.tinCertStatus == DocUploadStatus.done
                              ? '${kycState.tinCertFileName} · Uploaded'
                              : 'PDF, JPG or PNG · Max 10MB',
                          isDone: kycState.tinCertStatus == DocUploadStatus.done,
                          onActionTap: () {
                            ref
                                .read(businessKycProvider.notifier)
                                .toggleTinCertUpload();
                          },
                        ),
                        const SizedBox(height: 18),

                        // Info security box
                        GlassContainer(
                          borderRadius: BorderRadius.circular(16),
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                PhosphorIconsRegular.shieldCheck,
                                size: 18,
                                color: AppColors.accent,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Your documents are encrypted and only used to confirm your business is real — they're never shown publicly.",
                                  style: GoogleFonts.inter(
                                    fontSize: 11.5,
                                    height: 1.55,
                                    color: onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Submit CTA
                        GoldPillButton(
                          label: 'Submit for Review',
                          onPressed: kycState.canSubmit ? _submit : null,
                          trailing: const Icon(PhosphorIconsBold.arrowRight),
                        ),
                        const SizedBox(height: 14),

                        // Skip / Finish later note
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
                                  const TextSpan(text: 'Not ready? '),
                                  TextSpan(
                                    text: 'Finish this later',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  const TextSpan(
                                      text: ' — you can browse in the meantime.'),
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
}

class _KycDocCard extends StatelessWidget {
  const _KycDocCard({
    required this.title,
    required this.subtitle,
    required this.isDone,
    required this.onActionTap,
  });

  final String title;
  final String subtitle;
  final bool isDone;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final faint = isDark
        ? Colors.white.withValues(alpha: 0.42)
        : AppColors.darkText.withValues(alpha: 0.4);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDone
              ? AppColors.success.withValues(alpha: 0.5)
              : isDark
                  ? Colors.white.withValues(alpha: 0.22)
                  : AppColors.darkText.withValues(alpha: 0.18),
          width: 1.5,
          style: isDone ? BorderStyle.solid : BorderStyle.solid,
        ),
      ),
      child: GlassContainer(
        borderRadius: BorderRadius.circular(18),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDone
                    ? AppColors.success.withValues(alpha: 0.16)
                    : AppColors.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isDone
                    ? PhosphorIconsRegular.fileText
                    : PhosphorIconsRegular.uploadSimple,
                size: 20,
                color: isDone ? AppColors.success : AppColors.accent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: isDone ? AppColors.success : faint,
                      fontWeight:
                          isDone ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ScaleOnTap(
              onTap: onActionTap,
              child: isDone
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            PhosphorIconsBold.check,
                            size: 12,
                            color: AppColors.success,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Done',
                            style: GoogleFonts.inter(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        'Upload',
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.accent,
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
