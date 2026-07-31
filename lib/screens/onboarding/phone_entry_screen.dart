import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../utils/eth_phone.dart';
import '../../widgets/widgets.dart';

/// Screen 02 — Phone number entry (`02-phone-entry.html`) · REQ-AUTH-01
class PhoneEntryScreen extends StatefulWidget {
  const PhoneEntryScreen({super.key});

  @override
  State<PhoneEntryScreen> createState() => _PhoneEntryScreenState();
}

class _PhoneEntryScreenState extends State<PhoneEntryScreen> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    // Prefill matches mockup demo value.
    _controller = TextEditingController(text: EthPhone.formatDisplay('912345678'));
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String get _digits => EthPhone.digitsOnly(_controller.text);
  bool get _canSubmit => EthPhone.isValid(_digits);

  void _onPhoneChanged(String value) {
    final formatted = EthPhone.formatDisplay(value);
    if (formatted != value) {
      _controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
    setState(() {});
  }

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    context.go(AppRoutes.otpVerification);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);
    final faint = isDark
        ? Colors.white.withValues(alpha: 0.42)
        : AppColors.darkText.withValues(alpha: 0.4);
    final divider = isDark
        ? Colors.white.withValues(alpha: 0.15)
        : AppColors.darkText.withValues(alpha: 0.12);

    final overlay = isDark
        ? SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent)
        : SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Scaffold(
        body: AmbientGradientBackground(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(26, 0, 26, 0),
              child: CustomScrollView(
                slivers: [
                  // hasScrollBody: true avoids overflow when content > viewport
                  // (common on short test surfaces / landscape).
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
                            }
                          },
                        ),
                        const SizedBox(height: 24),
                        StepTag(label: l10n.phoneStepTag),
                        const SizedBox(height: 16),
                        Text(
                          l10n.phoneTitle,
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 280),
                          child: Text(
                            l10n.phoneDescription,
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              height: 1.55,
                              color: dim,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          l10n.phoneFieldLabel.toUpperCase(),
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
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 17,
                                ),
                                child: Text(
                                  '${EthPhone.flag} ${EthPhone.countryCode}',
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: onSurface,
                                  ),
                                ),
                              ),
                              Container(width: 1, height: 28, color: divider),
                              Expanded(
                                child: TextField(
                                  controller: _controller,
                                  focusNode: _focusNode,
                                  keyboardType: TextInputType.phone,
                                  textInputAction: TextInputAction.done,
                                  onChanged: _onPhoneChanged,
                                  onSubmitted: (_) => _submit(),
                                  style: GoogleFonts.inter(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.02 * 15.5,
                                    color: onSurface,
                                  ),
                                  cursorColor: AppColors.accent,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'[\d\s]'),
                                    ),
                                    LengthLimitingTextInputFormatter(11),
                                  ],
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 17,
                                    ),
                                    hintText: l10n.phonePlaceholder,
                                    hintStyle: GoogleFonts.inter(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w500,
                                      color: onSurface.withValues(alpha: 0.35),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 1, left: 4),
                              child: Icon(
                                PhosphorIconsRegular.info,
                                size: 13,
                                color: faint,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                l10n.phoneHint,
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  color: faint,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 26),
                        GoldPillButton(
                          label: l10n.phoneCta,
                          onPressed: _canSubmit ? _submit : null,
                          trailing: const Icon(PhosphorIconsBold.arrowRight),
                        ),
                        const SizedBox(height: 26),
                        Row(
                          children: [
                            Expanded(child: Divider(color: divider, height: 1)),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                l10n.phoneOrContinue,
                                style: GoogleFonts.inter(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.04 * 10.5,
                                  color: faint,
                                ),
                              ),
                            ),
                            Expanded(child: Divider(color: divider, height: 1)),
                          ],
                        ),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Expanded(
                              child: _SocialButton(
                                label: l10n.phoneGoogle,
                                icon: const _GoogleGlyph(),
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _SocialButton(
                                label: l10n.phoneFacebook,
                                icon: const Icon(
                                  PhosphorIconsFill.facebookLogo,
                                  size: 16,
                                  color: Color(0xFF1877F2),
                                ),
                                onTap: () {},
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: Text.rich(
                            TextSpan(
                              style:
                                  GoogleFonts.inter(fontSize: 12, color: dim),
                              children: [
                                TextSpan(text: l10n.phoneNoAccount),
                                const TextSpan(text: ' '),
                                TextSpan(
                                  text: l10n.phoneSignUp,
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.accent,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 48),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Text.rich(
                            TextSpan(
                              style: GoogleFonts.inter(
                                fontSize: 10.5,
                                height: 1.5,
                                color: faint,
                              ),
                              children: [
                                TextSpan(text: l10n.phoneTermsPrefix),
                                TextSpan(
                                  text: l10n.phoneTerms,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(text: l10n.phoneTermsAnd),
                                TextSpan(
                                  text: l10n.phonePrivacy,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const TextSpan(text: '.'),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return ScaleOnTap(
      onTap: onTap,
      child: GlassContainer(
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoogleGlyph extends StatelessWidget {
  const _GoogleGlyph();

  @override
  Widget build(BuildContext context) {
    // Compact four-color G mark approximating the mockup SVG.
    return SizedBox(
      width: 16,
      height: 16,
      child: CustomPaint(painter: _GooglePainter()),
    );
  }
}

class _GooglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.22
      ..strokeCap = StrokeCap.butt;

    const colors = [
      Color(0xFFEA4335),
      Color(0xFFFBBC05),
      Color(0xFF34A853),
      Color(0xFF4285F4),
    ];
    for (var i = 0; i < 4; i++) {
      stroke.color = colors[i];
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r - stroke.strokeWidth / 2),
        (-0.4 + i * 1.55),
        1.4,
        false,
        stroke,
      );
    }
    canvas.drawLine(
      Offset(cx, cy),
      Offset(size.width, cy),
      Paint()
        ..color = const Color(0xFF4285F4)
        ..strokeWidth = size.width * 0.18
        ..strokeCap = StrokeCap.square,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
