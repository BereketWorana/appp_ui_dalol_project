import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class ManageRoomInventoryScreen extends ConsumerStatefulWidget {
  const ManageRoomInventoryScreen({super.key});

  @override
  ConsumerState<ManageRoomInventoryScreen> createState() =>
      _ManageRoomInventoryScreenState();
}

class _ManageRoomInventoryScreenState
    extends ConsumerState<ManageRoomInventoryScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);
  static const _green = Color(0xFF6FC29B);
  static const _rust = Color(0xFFE08361);

  int _sleeps = 2;
  int _roomsAvailable = 6;
  final _priceController = TextEditingController(text: '3,200');
  final _weekendPriceController = TextEditingController(text: '3,800');
  bool _weekendPricing = true;

  final List<Map<String, dynamic>> _week = [
    {'dow': 'Fri', 'day': '24', 'label': '4 left', 'state': 'open'},
    {'dow': 'Sat', 'day': '25', 'label': '1 left', 'state': 'low'},
    {'dow': 'Sun', 'day': '26', 'label': '5 left', 'state': 'open'},
    {'dow': 'Mon', 'day': '27', 'label': '6 left', 'state': 'open'},
    {'dow': 'Tue', 'day': '28', 'label': 'Blocked', 'state': 'blocked'},
    {'dow': 'Wed', 'day': '29', 'label': '6 left', 'state': 'open'},
    {'dow': 'Thu', 'day': '30', 'label': '6 left', 'state': 'open'},
  ];

  @override
  void dispose() {
    _priceController.dispose();
    _weekendPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 22, right: 22, top: 8,
            bottom: MediaQuery.of(context).padding.bottom + 36,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleBtn(Icons.arrow_back, () => Navigator.of(context).maybePop()),
                  _circleBtn(Icons.delete_outline, () {}, iconColor: _rust),
                ],
              ),
              const SizedBox(height: 20),
              _pill('Lucy Hotel Lalibela'),
              const SizedBox(height: 16),
              Text('Standard Room',
                  style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 23, fontWeight: FontWeight.w600, color: _cream)),
              const SizedBox(height: 8),
              Text("Set how many rooms of this type you have, nightly price, and when they're bookable.",
                  style: GoogleFonts.inter(fontSize: 13, color: _cream.withValues(alpha: 0.6))),
              const SizedBox(height: 22),
              _label('Room name'),
              _textField('Standard Room'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Sleeps'),
                        _stepper(_sleeps, (v) => setState(() => _sleeps = v)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Rooms available'),
                        _stepper(_roomsAvailable, (v) => setState(() => _roomsAvailable = v)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _label('Nightly price'),
              _priceField(_priceController),
              const SizedBox(height: 16),
              _glassBox(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Weekend pricing', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                          Text('Charge a different rate Fri–Sat', style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
                        ],
                      ),
                    ),
                    Switch(
                      value: _weekendPricing,
                      activeThumbColor: _gold,
                      onChanged: (v) => setState(() => _weekendPricing = v),
                    ),
                  ],
                ),
              ),
              if (_weekendPricing) ...[
                const SizedBox(height: 16),
                _label('Weekend nightly price'),
                _priceField(_weekendPriceController),
              ],
              const SizedBox(height: 20),
              _label('Availability — next 7 days'),
              Row(
                children: [
                  _legendDot(_green, 'Open'),
                  const SizedBox(width: 14),
                  _legendDot(_gold, 'Low stock'),
                  const SizedBox(width: 14),
                  _legendDot(_rust, 'Blocked'),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 78,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _week.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, i) => _dayCard(i),
                ),
              ),
              const SizedBox(height: 8),
              Text('Tap a day to block it for maintenance or private use.',
                  style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
              const SizedBox(height: 20),
              _label('This month at a glance'),
              Row(
                children: [
                  _summaryCard('82%', 'Occupancy', _gold),
                  const SizedBox(width: 10),
                  _summaryCard('27', 'Nights booked', _cream),
                  const SizedBox(width: 10),
                  _summaryCard('86.4K', 'ETB earned', _green),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        side: BorderSide(color: _cream.withValues(alpha: 0.25), width: 1.5),
                      ),
                      child: Text('Cancel', style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w800, color: _cream)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _gold,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Save Changes', style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w800, color: const Color(0xFF15120E))),
                          const SizedBox(width: 6),
                          const Icon(Icons.check, size: 14, color: Color(0xFF15120E)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dayCard(int i) {
    final day = _week[i];
    final state = day['state'] as String;
    final color = state == 'blocked' ? _rust : state == 'low' ? _gold : _green;
    return GestureDetector(
      onTap: () {
        setState(() {
          if (state == 'blocked') {
            _week[i]['state'] = 'open';
            _week[i]['label'] = '6 left';
          } else {
            _week[i]['state'] = 'blocked';
            _week[i]['label'] = 'Blocked';
          }
        });
      },
      child: _glassBox(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
        border: i == 0 ? Border.all(color: _gold, width: 1.5) : null,
        child: SizedBox(
          width: 44,
          child: Column(
            children: [
              Text(day['dow'], style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: _cream.withValues(alpha: 0.5))),
              const SizedBox(height: 4),
              Text(day['day'], style: GoogleFonts.fraunces(fontSize: 15, fontWeight: FontWeight.w700, color: _cream)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(100)),
                child: Text(day['label'], style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w800, color: color)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(String num, String label, Color color) {
    return Expanded(
      child: _glassBox(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Text(num, style: GoogleFonts.fraunces(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label.toUpperCase(), style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: _cream.withValues(alpha: 0.42))),
          ],
        ),
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.6))),
      ],
    );
  }

  Widget _stepper(int value, ValueChanged<int> onChanged) {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _stepBtn(Icons.remove, () { if (value > 1) onChanged(value - 1); }),
          Text('$value', style: GoogleFonts.fraunces(fontSize: 17, fontWeight: FontWeight.w700, color: _cream)),
          _stepBtn(Icons.add, () => onChanged(value + 1)),
        ],
      ),
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28, height: 28,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(9)),
        child: Icon(icon, size: 12, color: _cream),
      ),
    );
  }

  Widget _priceField(TextEditingController controller) {
    return _glassBox(
      child: Row(
        children: [
          Text('ETB', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w800, color: _cream.withValues(alpha: 0.5))),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: GoogleFonts.fraunces(fontSize: 20, fontWeight: FontWeight.w700, color: _cream),
              decoration: const InputDecoration(border: InputBorder.none),
            ),
          ),
          Text('/ night', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _cream.withValues(alpha: 0.5))),
        ],
      ),
    );
  }

  Widget _textField(String initial) {
    final controller = TextEditingController(text: initial);
    return _glassBox(
      child: TextField(
        controller: controller,
        style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _cream),
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text.toUpperCase(),
          style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w700, letterSpacing: 0.06, color: _cream.withValues(alpha: 0.42))),
    );
  }

  Widget _pill(String text) {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 5, height: 5, decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(text, style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w700, color: _cream)),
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
            width: 38, height: 38,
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

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding, BoxBorder? border}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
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