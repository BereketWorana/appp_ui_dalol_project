import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/event.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 23 — Event Detail + Ticket Selection (`23-event-detail-selection.html`).
class EventDetailScreen extends ConsumerStatefulWidget {
  final String eventId;
  const EventDetailScreen({super.key, required this.eventId});

  @override
  ConsumerState<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends ConsumerState<EventDetailScreen> {
  late HospitalityEvent _event;

  // Per-tier selected quantities; keyed by tier id.
  late final Map<String, int> _quantities;

  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _event = mockEvents.firstWhere(
      (e) => e.id == widget.eventId,
      orElse: () => mockEvents.first,
    );
    _quantities = {for (final t in _event.tiers) t.id: 0};
  }

  int get _totalTickets => _quantities.values.fold(0, (a, b) => a + b);
  double get _totalAmount => _event.tiers.fold(0.0, (sum, t) {
        return sum + t.price * (_quantities[t.id] ?? 0);
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        children: [
          // Scrollable content
          SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom + 110,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _hero(),
                Transform.translate(
                  offset: const Offset(0, -22),
                  child: _sheet(),
                ),
              ],
            ),
          ),
          // Sticky checkout bar (only shown when tickets selected)
          if (_totalTickets > 0)
            Positioned(
              left: 14, right: 14,
              bottom: MediaQuery.of(context).padding.bottom + 14,
              child: _checkoutBar(),
            ),
        ],
      ),
    );
  }

  // ── Hero ──────────────────────────────────────────────────────────────────

  Widget _hero() {
    return Container(
      height: 230,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3A2E5A), Color(0xFF181228)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleBtn(Icons.arrow_back, () => context.pop()),
              Row(
                children: [
                  _circleBtn(Icons.share_outlined, () {}),
                  const SizedBox(width: 8),
                  _circleBtn(Icons.favorite, () {}, iconColor: AppColors.accent),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Bottom sheet ──────────────────────────────────────────────────────────

  Widget _sheet() {
    return GlassContainer(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadii.cardLg),
      ),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          // Category tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.16),
              borderRadius: AppRadii.pillBorder,
            ),
            child: Text(
              _event.category.toUpperCase(),
              style: GoogleFonts.inter(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.accent),
            ),
          ),
          const SizedBox(height: 10),
          // Event name
          Text(
            _event.name,
            style: GoogleFonts.fraunces(
              fontStyle: FontStyle.italic,
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: AppColors.cream,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 14),
          // Info rows
          _infoRow(Icons.calendar_today_outlined,
              '${_event.month} ${_event.day} · ${_event.timeLabel}',
              'Add to calendar'),
          const SizedBox(height: 11),
          _infoRow(Icons.location_on_outlined, _event.location,
              '2.1 km away · View on map'),
          const SizedBox(height: 11),
          _infoRow(Icons.camera_outlined, 'Verified organizer',
              'Habesha Hospitality partner'),
          const SizedBox(height: 18),
          // Going strip
          _goingStrip(),
          const SizedBox(height: 20),
          // About
          _aboutSection(),
          const SizedBox(height: 20),
          // Tickets
          if (_event.tiers.isNotEmpty) ...[
            Text('Select tickets',
                style: GoogleFonts.fraunces(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.cream)),
            const SizedBox(height: 10),
            ..._event.tiers.map(_tierCard),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // ── Info row ──────────────────────────────────────────────────────────────

  Widget _infoRow(IconData icon, String title, String sub) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 16, color: AppColors.accent),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: GoogleFonts.inter(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream)),
            Text(sub,
                style: GoogleFonts.inter(
                    fontSize: 10.5,
                    color: AppColors.cream.withValues(alpha: 0.6))),
          ],
        ),
      ],
    );
  }

  // ── Going strip ───────────────────────────────────────────────────────────

  Widget _goingStrip() {
    const avatars = [
      ('HM', Color(0xFFE3A93F), Color(0xFFC47F2A)),
      ('DT', Color(0xFF8AC4A8), Color(0xFF4D8A6F)),
      ('SB', Color(0xFFC48AC4), Color(0xFF8A4D8A)),
    ];
    return Row(
      children: [
        SizedBox(
          width: 56,
          height: 26,
          child: Stack(
            children: List.generate(avatars.length, (i) {
              final (initials, c1, c2) = avatars[i];
              return Positioned(
                left: i * 14.0,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [c1, c2]),
                    border: Border.all(color: AppColors.darkBg, width: 1.5),
                  ),
                  child: Center(
                    child: Text(initials,
                        style: GoogleFonts.fraunces(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkOnAccent)),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 8),
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(
                fontSize: 11.5,
                color: AppColors.cream.withValues(alpha: 0.6)),
            children: [
              TextSpan(
                text: '2,140 ',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700, color: AppColors.cream),
              ),
              const TextSpan(text: 'people going'),
            ],
          ),
        ),
      ],
    );
  }

  // ── About section ─────────────────────────────────────────────────────────

  Widget _aboutSection() {
    final description = _event.description.isNotEmpty
        ? _event.description
        : 'Join thousands celebrating this unique cultural event. '
            'Enjoy traditional music, food, and festivities.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About this event',
            style: GoogleFonts.fraunces(
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                color: AppColors.cream)),
        const SizedBox(height: 8),
        Text(
          _expanded || description.length < 140
              ? description
              : '${description.substring(0, 140)}…',
          style: GoogleFonts.inter(
              fontSize: 12.5,
              height: 1.6,
              color: AppColors.cream.withValues(alpha: 0.6)),
        ),
        if (description.length >= 140) ...[
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Text(
              _expanded ? 'Show less' : 'Read more',
              style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accent,
                  decoration: TextDecoration.underline),
            ),
          ),
        ],
      ],
    );
  }

  // ── Tier card ─────────────────────────────────────────────────────────────

  Widget _tierCard(EventTicketTier tier) {
    final qty = _quantities[tier.id] ?? 0;
    final isSoldOut = tier.remaining == 0;
    final isSelected = qty > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Opacity(
        opacity: isSoldOut ? 0.55 : 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.cardSm),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadii.cardSm),
                border: Border.all(
                  color: isSelected
                      ? AppColors.accent
                      : Colors.white.withValues(alpha: 0.22),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(tier.name,
                                style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.cream)),
                            if (isSoldOut) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.error.withValues(alpha: 0.18),
                                  borderRadius: AppRadii.pillBorder,
                                ),
                                child: Text('Sold out',
                                    style: GoogleFonts.inter(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.error)),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(tier.description,
                            style: GoogleFonts.inter(
                                fontSize: 10.5,
                                color: AppColors.cream.withValues(alpha: 0.6))),
                        const SizedBox(height: 5),
                        Text(
                          isSoldOut
                              ? 'Sold out'
                              : '${tier.remaining} spots left',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: tier.remaining < 20
                                ? AppColors.accent
                                : AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        tier.price == 0
                            ? 'Free'
                            : 'ETB ${tier.price.toStringAsFixed(0)}',
                        style: GoogleFonts.fraunces(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: tier.price == 0
                              ? AppColors.cream
                              : AppColors.accent,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (!isSoldOut)
                        qty == 0
                            ? GestureDetector(
                                onTap: () =>
                                    setState(() => _quantities[tier.id] = 1),
                                child: Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: AppColors.accent
                                        .withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.add,
                                      size: 13, color: AppColors.accent),
                                ),
                              )
                            : _tierStepper(tier, qty),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tierStepper(EventTicketTier tier, int qty) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _qtyBtn(Icons.remove, () {
                setState(() {
                  if (qty > 0) _quantities[tier.id] = qty - 1;
                });
              }),
              SizedBox(
                width: 20,
                child: Text('$qty',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.cream)),
              ),
              _qtyBtn(Icons.add, () {
                setState(() => _quantities[tier.id] = qty + 1);
              }, gold: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _qtyBtn(IconData icon, VoidCallback onTap, {bool gold = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon,
            size: 10, color: gold ? AppColors.accent : AppColors.cream),
      ),
    );
  }

  // ── Checkout bar ──────────────────────────────────────────────────────────

  Widget _checkoutBar() {
    final isFree = _totalAmount == 0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_totalTickets ticket${_totalTickets > 1 ? 's' : ''}',
                      style: GoogleFonts.inter(
                          fontSize: 10,
                          color: AppColors.cream.withValues(alpha: 0.6)),
                    ),
                    Text(
                      isFree
                          ? 'Free'
                          : 'ETB ${_totalAmount.toStringAsFixed(0)}',
                      style: GoogleFonts.fraunces(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 13),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.35),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text('Get Tickets',
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkOnAccent)),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward,
                          size: 12, color: AppColors.darkOnAccent),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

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
            child: Icon(icon, color: iconColor ?? AppColors.cream, size: 15),
          ),
        ),
      ),
    );
  }
}
