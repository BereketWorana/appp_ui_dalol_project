import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../providers/onboarding_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 03 — OTP Verification (`03-otp-verification.html`) · REQ-AUTH-01
class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends ConsumerState<OtpVerificationScreen> {
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    // Prefill demo digits: "4", "7", "2"
    _controllers[0].text = '4';
    _controllers[1].text = '7';
    _controllers[2].text = '2';

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(otpProvider.notifier).setDigit(0, '4');
      ref.read(otpProvider.notifier).setDigit(1, '7');
      ref.read(otpProvider.notifier).setDigit(2, '2');
      _focusNodes[3].requestFocus();
    });
  }

  @override
  void dispose() {
    for (final fn in _focusNodes) {
      fn.dispose();
    }
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _onDigitInput(int index, String value) {
    if (value.isNotEmpty) {
      final char = value.substring(value.length - 1);
      _controllers[index].text = char;
      ref.read(otpProvider.notifier).setDigit(index, char);

      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else {
      ref.read(otpProvider.notifier).clearDigit(index);
    }
  }

  void _onKey(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _controllers[index - 1].text = '';
        ref.read(otpProvider.notifier).clearDigit(index - 1);
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _verify() {
    final success = ref.read(otpProvider.notifier).verifyCode();
    if (success) {
      context.go(AppRoutes.roleSelection);
    }
  }

  @override
  Widget build(BuildContext context) {
    final phone = ref.watch(phoneNumberProvider);
    final otpState = ref.watch(otpProvider);
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final dim = isDark
        ? Colors.white.withValues(alpha: 0.6)
        : AppColors.darkText.withValues(alpha: 0.55);
    final faint = isDark
        ? Colors.white.withValues(alpha: 0.42)
        : AppColors.darkText.withValues(alpha: 0.4);

    final overlay = isDark
        ? SystemUiOverlayStyle.light
            .copyWith(statusBarColor: Colors.transparent)
        : SystemUiOverlayStyle.dark
            .copyWith(statusBarColor: Colors.transparent);

    final bottomPadding = MediaQuery.of(context).padding.bottom + 24;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Scaffold(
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
                              context.go(AppRoutes.phoneEntry);
                            }
                          },
                        ),
                        const SizedBox(height: 24),
                        const StepTag(label: 'Step 2 of 2'),
                        const SizedBox(height: 16),
                        Text(
                          'Enter the code',
                          style: GoogleFonts.fraunces(
                            fontStyle: FontStyle.italic,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                            color: onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text.rich(
                          TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              height: 1.55,
                              color: dim,
                            ),
                            children: [
                              const TextSpan(text: 'We sent a 6-digit code to '),
                              TextSpan(
                                text: phone,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: onSurface,
                                ),
                              ),
                              const TextSpan(text: '. '),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => context.go(AppRoutes.phoneEntry),
                                  child: Text(
                                    'Edit',
                                    style: GoogleFonts.inter(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.accent,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),

                        // OTP Boxes Row
                        Row(
                          children: List.generate(6, (i) {
                            final digit = otpState.digits[i];
                            final isFocused = _focusNodes[i].hasFocus;
                            final isError = otpState.isError;

                            BorderRadius boxRadius =
                                BorderRadius.circular(16);

                            return Expanded(
                              child: Container(
                                margin: EdgeInsets.only(
                                  right: i < 5 ? 8 : 0,
                                ),
                                child: AspectRatio(
                                  aspectRatio: 1 / 1.08,
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 150),
                                    decoration: BoxDecoration(
                                      borderRadius: boxRadius,
                                      border: Border.all(
                                        color: isError
                                            ? AppColors.error
                                            : isFocused
                                                ? AppColors.accent
                                                : isDark
                                                    ? AppColors.glassBorder
                                                    : AppColors
                                                        .glassBorderLight,
                                        width: isFocused || isError ? 1.5 : 1.0,
                                      ),
                                      boxShadow: isFocused
                                          ? [
                                              BoxShadow(
                                                color: AppColors.accent
                                                    .withValues(alpha: 0.18),
                                                blurRadius: 10,
                                                spreadRadius: 2,
                                              )
                                            ]
                                          : null,
                                    ),
                                    child: GlassContainer(
                                      borderRadius: boxRadius,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          KeyboardListener(
                                            focusNode: FocusNode(),
                                            onKeyEvent: (event) => _onKey(i, event),
                                            child: TextField(
                                              controller: _controllers[i],
                                              focusNode: _focusNodes[i],
                                              keyboardType:
                                                  TextInputType.number,
                                              textAlign: TextAlign.center,
                                              maxLength: 1,
                                              showCursor: false,
                                              cursorColor: AppColors.accent,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly
                                              ],
                                              onChanged: (val) =>
                                                  _onDigitInput(i, val),
                                              style: GoogleFonts.fraunces(
                                                fontSize: 22,
                                                fontWeight: FontWeight.w700,
                                                color: isError
                                                    ? AppColors.error
                                                    : onSurface,
                                              ),
                                              decoration:
                                                  const InputDecoration(
                                                counterText: '',
                                                border: InputBorder.none,
                                                contentPadding: EdgeInsets.zero,
                                              ),
                                            ),
                                          ),
                                          if (isFocused && digit.isEmpty)
                                            const _BlinkingCursor(),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 14),

                        // Feedback Row (Error State)
                        if (otpState.isError &&
                            otpState.errorMessage != null) ...[
                          Row(
                            children: [
                              const Icon(
                                PhosphorIconsRegular.xCircle,
                                size: 16,
                                color: AppColors.error,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                otpState.errorMessage!,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.error,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                        ],

                        // Timer / Resend Block
                        if (!otpState.isLockedOut) ...[
                          Center(
                            child: otpState.isResendReady
                                ? ScaleOnTap(
                                    onTap: () => ref
                                        .read(otpProvider.notifier)
                                        .resendCode(),
                                    child: Text(
                                      'Resend code',
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.accent,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColors.accent,
                                      ),
                                    ),
                                  )
                                : Text.rich(
                                    TextSpan(
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        color: faint,
                                      ),
                                      children: [
                                        const TextSpan(
                                            text: 'Resend code in '),
                                        TextSpan(
                                          text:
                                              '0:${otpState.resendSeconds.toString().padLeft(2, '0')}',
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w800,
                                            color: dim,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                          ),
                        ],

                        // Locked out box
                        if (otpState.isLockedOut) ...[
                          const SizedBox(height: 8),
                          GlassContainer(
                            borderRadius: BorderRadius.circular(18),
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                const Icon(
                                  PhosphorIconsBold.lockKey,
                                  size: 20,
                                  color: AppColors.error,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Too many attempts',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text.rich(
                                        TextSpan(
                                          style: GoogleFonts.inter(
                                            fontSize: 11,
                                            height: 1.4,
                                            color: dim,
                                          ),
                                          children: [
                                            const TextSpan(
                                                text:
                                                    "You've entered the wrong code 3 times. Try again in "),
                                            TextSpan(
                                              text:
                                                  '0:${otpState.lockoutSeconds.toString().padLeft(2, '0')}',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.error,
                                              ),
                                            ),
                                            const TextSpan(
                                                text:
                                                    ', or start over with a new number.'),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        const Spacer(),

                        // CTA Button
                        GoldPillButton(
                          label: 'Verify & Continue',
                          onPressed:
                              (!otpState.isLockedOut) ? _verify : null,
                          trailing: const Icon(PhosphorIconsBold.arrowRight),
                        ),
                        const SizedBox(height: 18),

                        // Footer Note
                        Center(
                          child: GestureDetector(
                            onTap: () => context.go(AppRoutes.phoneEntry),
                            child: Text.rich(
                              TextSpan(
                                style: GoogleFonts.inter(
                                    fontSize: 12, color: dim),
                                children: [
                                  const TextSpan(text: 'Wrong number? '),
                                  TextSpan(
                                    text: 'Start over',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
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
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 2,
        height: 20,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
