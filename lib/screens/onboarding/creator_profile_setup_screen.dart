import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

enum PayoutMethod { bank, telebirr, wallet }

class CreatorProfileSetupScreen extends ConsumerStatefulWidget {
  const CreatorProfileSetupScreen({super.key});

  @override
  ConsumerState<CreatorProfileSetupScreen> createState() =>
      _CreatorProfileSetupScreenState();
}

class _CreatorProfileSetupScreenState
    extends ConsumerState<CreatorProfileSetupScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);

  PayoutMethod _selectedMethod = PayoutMethod.bank;

  final _nameController = TextEditingController(text: 'Selam Bekele');
  final _bankNameController =
      TextEditingController(text: 'Commercial Bank of Ethiopia');
  final _accountNumberController = TextEditingController(text: '1000284471');
  final _accountHolderController = TextEditingController(text: 'Selam Bekele');

  @override
  void dispose() {
    _nameController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _accountHolderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 26,
            right: 26,
            top: 0,
            bottom: MediaQuery.of(context).padding.bottom + 34,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _circleBtn(Icons.arrow_back, () => Navigator.of(context).maybePop()),
              const SizedBox(height: 22),
              _pill('Final step · Creator'),
              const SizedBox(height: 10),
              Text(
                'Set up your payouts',
                style: GoogleFonts.fraunces(
                  fontStyle: FontStyle.italic,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: _cream,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 290,
                child: Text(
                  'Add where we should send your earnings from views, ads, and partnerships.',
                  style: GoogleFonts.inter(
                    fontSize: 13.5,
                    height: 1.55,
                    color: _cream.withValues(alpha: 0.6),
                  ),
                ),
              ),
              _label('Creator name'),
              _textField(_nameController),
              const SizedBox(height: 6),
              _label('Payout method'),
              _methodCard(
                method: PayoutMethod.bank,
                icon: Icons.account_balance_outlined,
                title: 'Bank transfer',
                subtitle: 'CBE, Awash, Dashen & more · 1–2 business days',
              ),
              const SizedBox(height: 10),
              _methodCard(
                method: PayoutMethod.telebirr,
                icon: Icons.phone_android_outlined,
                title: 'Telebirr',
                subtitle: 'Instant to your mobile wallet',
              ),
              const SizedBox(height: 10),
              _methodCard(
                method: PayoutMethod.wallet,
                icon: Icons.account_balance_wallet_outlined,
                title: 'In-app wallet',
                subtitle: 'Keep it in Habesha Wallet, cash out anytime',
              ),
              if (_selectedMethod == PayoutMethod.bank) ...[
                const SizedBox(height: 6),
                _label('Bank details'),
                _textField(_bankNameController),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _textField(_accountNumberController)),
                    const SizedBox(width: 12),
                    Expanded(child: _textField(_accountHolderController)),
                  ],
                ),
              ],
              const SizedBox(height: 22),
              _glassBox(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, size: 16, color: _gold),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How creator earnings work',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: _cream,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Ad revenue and brand partnership payouts are released '
                            'monthly on the 1st. A 5% platform fee applies before payout.',
                            style: GoogleFonts.inter(
                              fontSize: 11.5,
                              height: 1.55,
                              color: _cream.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              GestureDetector(
                onTap: () {
                  // TODO: submit payout method to backend, then route to
                  // /discover once the creator flow's destination is confirmed.
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: _gold.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Finish Setup',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF15120E),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 16, color: Color(0xFF15120E)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: GestureDetector(
                  onTap: () {
                    // TODO: skip payout setup, route to /discover.
                  },
                  child: RichText(
                    text: TextSpan(
                      style: GoogleFonts.inter(fontSize: 12, color: _cream.withValues(alpha: 0.6)),
                      children: [
                        const TextSpan(text: 'Not ready? '),
                        TextSpan(
                          text: 'Set up payouts later',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            color: _gold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _methodCard({
    required PayoutMethod method,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedMethod == method;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = method),
      child: _glassBox(
        border: isSelected ? Border.all(color: _gold, width: 1.5) : null,
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 19, color: _gold),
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
                      color: _cream,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? _gold : Colors.transparent,
                border: Border.all(
                  color: isSelected ? _gold : Colors.white.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 12, color: Color(0xFF15120E))
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: _glassBox(
        child: TextField(
          controller: controller,
          style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _cream),
          decoration: const InputDecoration(border: InputBorder.none, isDense: true),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 22),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.06,
          color: _cream.withValues(alpha: 0.42),
        ),
      ),
    );
  }

  Widget _pill(String text) {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w700, color: _cream),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap, {Color? iconColor}) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: Icon(icon, color: iconColor ?? _cream, size: 15),
          ),
        ),
      ),
    );
  }

  Widget _glassBox({
    required Widget child,
    EdgeInsetsGeometry? padding,
    BoxBorder? border,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
            border: border ?? Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: child,
        ),
      ),
    );
  }
}
