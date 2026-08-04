import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/hotel.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 11 — Booking Checkout (`11-booking-checkout.html`).
/// Receives the hotel id from the route; renders date picker, guest
/// steppers, room selector, bill summary, and "Pay & Confirm" bar.
class BookingCheckoutScreen extends ConsumerStatefulWidget {
  final String hotelId;
  const BookingCheckoutScreen({super.key, required this.hotelId});

  @override
  ConsumerState<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
}

class _BookingCheckoutScreenState extends ConsumerState<BookingCheckoutScreen> {
  static const _gold = AppColors.accent;
  static const _cream = AppColors.cream;
  static const _green = AppColors.success;
  static const _bgDark = AppColors.darkBg;

  late Hotel _hotel;

  // Date state (mock — real date picker wires here)
  final _checkIn = 'Sep 12';
  final _checkInDay = 'Friday';
  final _checkOut = 'Sep 15';
  final _checkOutDay = 'Monday · 3 nights';
  final int _nights = 3;

  int _adults = 2;
  int _children = 0;

  // Rooms: index of selected room
  int _selectedRoom = 0;

  // Payment method
  _PayMethod _selectedPayment = _PayMethod.telebirr;

  // Special requests
  final _requestController = TextEditingController(text: 'Early check-in if possible');

  @override
  void initState() {
    super.initState();
    _hotel = mockHotels.firstWhere(
      (h) => h.id == widget.hotelId,
      orElse: () => mockHotels.first,
    );
  }

  @override
  void dispose() {
    _requestController.dispose();
    super.dispose();
  }

  Room get _room => _hotel.rooms.isNotEmpty ? _hotel.rooms[_selectedRoom] : _fallbackRoom;

  // Fallback if hotel has no rooms defined in mock data
  static const _fallbackRoom = Room(name: 'Standard Room', pricePerNight: 3200, roomsAvailable: 6, sleeps: 2);

  double get _roomRate => _room.pricePerNight;
  double get _subtotal => _roomRate * _nights;
  double get _vat => _subtotal * 0.15;
  static const double _platformFee = 320;
  double get _total => _subtotal + _vat + _platformFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: Stack(
        children: [
          // Ambient gold blob
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.4, -0.7),
                  radius: 1.1,
                  colors: [_gold.withValues(alpha: 0.15), Colors.transparent],
                ),
              ),
            ),
          ),
          // Scrollable body
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 22, right: 22, top: 0,
                bottom: MediaQuery.of(context).padding.bottom + 110,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _topRow(),
                  const SizedBox(height: 20),
                  _propertyCard(),
                  const SizedBox(height: 22),
                  _sectionLabel('Select dates'),
                  _datePicker(),
                  const SizedBox(height: 20),
                  _sectionLabel('Guests'),
                  _guestStepper('Adults', 'Age 13+', _adults,
                      (v) => setState(() => _adults = v)),
                  const SizedBox(height: 10),
                  _guestStepper('Children', 'Age 2–12', _children,
                      (v) => setState(() => _children = v), min: 0),
                  const SizedBox(height: 20),
                  if (_hotel.rooms.length > 1) ...[
                    _sectionLabel('Choose room'),
                    ...List.generate(_hotel.rooms.length, _roomCard),
                    const SizedBox(height: 8),
                  ],
                  _sectionLabel('Special requests (optional)'),
                  _requestField(),
                  const SizedBox(height: 18),
                  _cancellationNotice(),
                  const SizedBox(height: 20),
                  _sectionLabel('Price summary'),
                  _billSummary(),
                  const SizedBox(height: 22),
                  _sectionLabel('Choose payment method'),
                  _paymentCard(_PayMethod.telebirr, Icons.phone_android_outlined,
                      'Telebirr', 'Instant · Ethiopian mobile wallet'),
                  const SizedBox(height: 10),
                  _paymentCard(_PayMethod.cbeBirr, Icons.credit_card_outlined,
                      'CBE Birr', 'Commercial Bank of Ethiopia'),
                  const SizedBox(height: 10),
                  _paymentCard(_PayMethod.bankCard, Icons.payment_outlined,
                      'Bank Card', 'Visa · Mastercard · Amex'),
                ],
              ),
            ),
          ),
          // Sticky checkout bar
          Positioned(
            left: 14, right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 14,
            child: _checkoutBar(),
          ),
        ],
      ),
    );
  }

  // ── Top row ───────────────────────────────────────────────────────────────

  Widget _topRow() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _circleBtn(Icons.arrow_back, () => context.pop()),
          Text(
            'Confirm booking',
            style: GoogleFonts.fraunces(
              fontStyle: FontStyle.italic,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: _cream,
            ),
          ),
          const SizedBox(width: 38),
        ],
      ),
    );
  }

  // ── Property summary card ─────────────────────────────────────────────────

  Widget _propertyCard() {
    return _glassBox(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo placeholder
          Stack(
            children: [
              _hotel.coverPath != null
                  ? ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
                      child: Image.asset(_hotel.coverPath!, height: 110, width: double.infinity, fit: BoxFit.cover),
                    )
                  : Container(
                      height: 110,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF3A2E5A), Color(0xFF1A140E)],
                        ),
                        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
                      ),
                      child: const Center(child: Icon(Icons.image_not_supported, color: Colors.white24, size: 24)),
                    ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _gold.withValues(alpha: 0.9),
                    borderRadius: AppRadii.pillBorder,
                  ),
                  child: Text(
                    'Verified business',
                    style: GoogleFonts.inter(
                        fontSize: 8.5, fontWeight: FontWeight.w800, color: AppColors.darkOnAccent),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _hotel.name,
                  style: GoogleFonts.fraunces(
                      fontStyle: FontStyle.italic,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _cream),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 11, color: _cream.withValues(alpha: 0.5)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        _hotel.address,
                        style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Stat pills
                Row(
                  children: [
                    _statPill('${_hotel.rating} ★', isGold: true),
                    const SizedBox(width: 6),
                    _statPill('Free cancel', isGreen: true),
                    const SizedBox(width: 6),
                    _statPill('KYC Verified'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statPill(String text, {bool isGold = false, bool isGreen = false}) {
    final color = isGold ? _gold : isGreen ? _green : _cream;
    return Expanded(
      child: _glassBox(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
              fontSize: 11, fontWeight: FontWeight.w800, color: color),
        ),
      ),
    );
  }

  // ── Date picker ───────────────────────────────────────────────────────────

  Widget _datePicker() {
    return Row(
      children: [
        Expanded(child: _dateField('Check-in', _checkIn, _checkInDay)),
        Padding(
          padding: const EdgeInsets.only(top: 14, left: 8, right: 8),
          child: Icon(Icons.arrow_forward, size: 16, color: _cream.withValues(alpha: 0.4)),
        ),
        Expanded(child: _dateField('Check-out', _checkOut, _checkOutDay)),
      ],
    );
  }

  Widget _dateField(String label, String value, String sub) {
    return _glassBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(),
              style: GoogleFonts.inter(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.05,
                  color: _cream.withValues(alpha: 0.42))),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.fraunces(
                  fontSize: 16, fontWeight: FontWeight.w600, color: _cream)),
          const SizedBox(height: 1),
          Text(sub,
              style: GoogleFonts.inter(
                  fontSize: 10, color: _cream.withValues(alpha: 0.6))),
        ],
      ),
    );
  }

  // ── Guest steppers ────────────────────────────────────────────────────────

  Widget _guestStepper(
    String title,
    String sub,
    int value,
    ValueChanged<int> onChanged, {
    int min = 1,
  }) {
    return _glassBox(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.inter(
                        fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                Text(sub,
                    style: GoogleFonts.inter(
                        fontSize: 11, color: _cream.withValues(alpha: 0.6))),
              ],
            ),
          ),
          _stepBtn(Icons.remove,
              value > min ? () => onChanged(value - 1) : null),
          const SizedBox(width: 12),
          Text('$value',
              style: GoogleFonts.fraunces(
                  fontSize: 18, fontWeight: FontWeight.w700, color: _cream)),
          const SizedBox(width: 12),
          _stepBtn(Icons.add, () => onChanged(value + 1), active: true),
        ],
      ),
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback? onTap, {bool active = false}) {
    return GestureDetector(
      onTap: onTap,
      child: _glassBox(
        padding: EdgeInsets.zero,
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(
            icon,
            size: 11,
            color: onTap == null
                ? _cream.withValues(alpha: 0.25)
                : active
                    ? _gold
                    : _cream,
          ),
        ),
      ),
    );
  }

  // ── Room selector ─────────────────────────────────────────────────────────

  Widget _roomCard(int index) {
    final room = _hotel.rooms[index];
    final selected = index == _selectedRoom;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => setState(() => _selectedRoom = index),
        child: _glassBox(
          border: selected ? Border.all(color: _gold, width: 1.5) : null,
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFF3A3F2E),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(room.name,
                        style: GoogleFonts.inter(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _cream)),
                    const SizedBox(height: 2),
                    Text(
                        'Sleeps ${room.sleeps} · ${room.roomsAvailable} rooms left',
                        style: GoogleFonts.inter(
                            fontSize: 10.5,
                            color: _cream.withValues(alpha: 0.6))),
                    const SizedBox(height: 5),
                    RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: 'ETB ${room.pricePerNight.toStringAsFixed(0)}',
                          style: GoogleFonts.fraunces(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _cream),
                        ),
                        TextSpan(
                          text: ' /night',
                          style: GoogleFonts.inter(
                              fontSize: 10,
                              color: _cream.withValues(alpha: 0.6)),
                        ),
                      ]),
                    ),
                  ],
                ),
              ),
              // Radio
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? _gold : Colors.transparent,
                  border: Border.all(
                    color: selected ? _gold : _cream.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: selected
                    ? const Icon(Icons.check, size: 12, color: AppColors.darkOnAccent)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Special requests ──────────────────────────────────────────────────────

  Widget _requestField() {
    return _glassBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.edit_note_outlined,
                size: 14, color: _cream.withValues(alpha: 0.45)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _requestController,
              maxLines: 2,
              style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: _cream,
                  height: 1.5),
              decoration: InputDecoration(
                hintText: 'e.g. Late check-in, quiet room…',
                hintStyle: TextStyle(color: _cream.withValues(alpha: 0.4)),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Cancellation notice ───────────────────────────────────────────────────

  Widget _cancellationNotice() {
    return _glassBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 14, color: AppColors.success),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.inter(
                    fontSize: 11.5,
                    height: 1.5,
                    color: _cream.withValues(alpha: 0.6)),
                children: [
                  TextSpan(
                    text: 'Free cancellation ',
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w800, color: _cream),
                  ),
                  const TextSpan(
                    text:
                        'until Sep 11 at midnight. After that, a one-night charge applies.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Bill summary ──────────────────────────────────────────────────────────

  Widget _billSummary() {
    return Column(
      children: [
        _billRow(
            'ETB ${_roomRate.toStringAsFixed(0)} × $_nights nights',
            _subtotal),
        _billRow('Taxes & fees (15% VAT)', _vat),
        _billRow('Platform fee', _platformFee),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.only(top: 14),
          decoration: BoxDecoration(
            border: Border(
                top: BorderSide(color: _cream.withValues(alpha: 0.1))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total',
                  style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _cream)),
              Text('ETB ${_total.toStringAsFixed(0)}',
                  style: GoogleFonts.fraunces(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: _gold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _billRow(String label, double amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.inter(
                  fontSize: 12.5, color: _cream.withValues(alpha: 0.6))),
          Text('ETB ${amount.toStringAsFixed(0)}',
              style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _cream)),
        ],
      ),
    );
  }

  // ── Payment method selector ───────────────────────────────────────────────

  Widget _paymentCard(
    _PayMethod method,
    IconData icon,
    String title,
    String subtitle,
  ) {
    final selected = _selectedPayment == method;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = method),
      child: _glassBox(
        border: selected ? Border.all(color: _gold, width: 1.5) : null,
        child: Row(
          children: [
            // Icon container — mirrors room thumb proportions
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: _gold),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _cream)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: GoogleFonts.inter(
                          fontSize: 10.5,
                          color: _cream.withValues(alpha: 0.6))),
                ],
              ),
            ),
            // Radio dot — identical to _roomCard
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? _gold : Colors.transparent,
                border: Border.all(
                  color: selected ? _gold : _cream.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, size: 12, color: AppColors.darkOnAccent)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ── Checkout bar ──────────────────────────────────────────────────────────

  Widget _checkoutBar() {
    return GlassContainer(
      borderRadius: BorderRadius.circular(22),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_nights nights · ${_adults + _children} guest${_adults + _children > 1 ? 's' : ''}',
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      color: _cream.withValues(alpha: 0.6)),
                ),
                Text(
                  'ETB ${_total.toStringAsFixed(0)}',
                  style: GoogleFonts.fraunces(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: _gold),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => context.pushNamed('payment-confirmation'),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 22, vertical: 14),
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(100),
                boxShadow: [
                  BoxShadow(
                    color: _gold.withValues(alpha: 0.35),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text('Pay & Confirm',
                      style: GoogleFonts.inter(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.darkOnAccent)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward,
                      size: 13, color: AppColors.darkOnAccent),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.06,
          color: _cream.withValues(alpha: 0.42),
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GlassContainer(
      width: 38, height: 38,
      borderRadius: BorderRadius.circular(AppRadii.avatar),
      onTap: onTap,
      child: Center(child: Icon(icon, color: _cream, size: 15)),
    );
  }

  Widget _glassBox({
    required Widget child,
    EdgeInsetsGeometry? padding,
    BoxBorder? border,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: border,
      ),
      child: GlassContainer(
        borderRadius: BorderRadius.circular(16),
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: child,
      ),
    );
  }
}

enum _PayMethod { telebirr, cbeBirr, bankCard }
