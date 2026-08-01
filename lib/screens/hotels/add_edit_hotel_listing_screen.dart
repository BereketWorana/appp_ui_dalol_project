import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class AddEditHotelListingScreen extends ConsumerStatefulWidget {
  const AddEditHotelListingScreen({super.key});

  @override
  ConsumerState<AddEditHotelListingScreen> createState() =>
      _AddEditHotelListingScreenState();
}

class _AddEditHotelListingScreenState
    extends ConsumerState<AddEditHotelListingScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);

  final _hotelNameController =
      TextEditingController(text: 'Lucy Hotel Lalibela');
  final _addressController =
      TextEditingController(text: 'Sq. Kidus Giyorgis Rd, Lalibela');
  final _descriptionController = TextEditingController(
      text:
          'A boutique hotel steps from the rock-hewn churches, with rooftop views over the escarpment and traditional Ethiopian breakfast included.');
  final _priceController = TextEditingController(text: '3,200');

  int _starRating = 3;
  final Set<String> _selectedAmenities = {
    'Free WiFi',
    'Parking',
    'Breakfast included',
    'Pool',
  };
  final List<Map<String, String>> _roomTypes = [
    {'name': 'Standard Room', 'meta': 'ETB 3,200/night · 6 rooms · Sleeps 2'},
    {
      'name': 'Deluxe Rooftop Suite',
      'meta': 'ETB 5,600/night · 3 rooms · Sleeps 2'
    },
  ];

  final List<String> _allAmenities = const [
    'Free WiFi',
    'Parking',
    'Breakfast included',
    'Pool',
    'Air conditioning',
    'Pet friendly',
  ];

  @override
  void dispose() {
    _hotelNameController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: Stack(
        children: [
          // Ambient gradient background
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.5, -0.7),
                  radius: 1.2,
                  colors: [
                    _gold.withValues(alpha: 0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 22,
                right: 22,
                top: 8,
                bottom: MediaQuery.of(context).padding.bottom + 36,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _topRow(),
                  const SizedBox(height: 20),
                  _heroBlock(),
                  const SizedBox(height: 22),
                  _sectionLabel('Photos', trailing: 'Min. 3 required'),
                  _photoGrid(),
                  const SizedBox(height: 22),
                  _sectionLabel('Hotel name'),
                  _textField(_hotelNameController, 'e.g. Lucy Hotel Lalibela'),
                  const SizedBox(height: 18),
                  _sectionLabel('Address'),
                  _textField(_addressController, 'Street, area, city',
                      trailingIcon: Icons.location_on_outlined),
                  const SizedBox(height: 18),
                  _sectionLabel('Star rating'),
                  _starRow(),
                  const SizedBox(height: 18),
                  _sectionLabel('Amenities'),
                  _amenityGrid(),
                  const SizedBox(height: 18),
                  _sectionLabel('Description'),
                  _textArea(_descriptionController),
                  const SizedBox(height: 18),
                  _sectionLabel('Base price per night'),
                  _priceField(),
                  const SizedBox(height: 18),
                  _sectionLabel('Cancellation policy'),
                  _policyCard(),
                  const SizedBox(height: 18),
                  _sectionLabel('Room types', trailing: 'Add at least 1'),
                  ..._roomTypes.map(_roomRow),
                  _addRoomButton(),
                  const SizedBox(height: 24),
                  _bottomButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Pieces ----

  Widget _topRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _glassCircleButton(
          icon: Icons.arrow_back,
          onTap: () => Navigator.of(context).maybePop(),
        ),
        _glassPill('Draft saved · 9:40 AM', dim: true),
      ],
    );
  }

  Widget _heroBlock() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _glassPill('New listing · Hotel', dotted: true),
        const SizedBox(height: 16),
        Text(
          'Create your hotel listing',
          style: GoogleFonts.fraunces(
            fontStyle: FontStyle.italic,
            fontSize: 23,
            fontWeight: FontWeight.w600,
            color: _cream,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "This is what guests see when they search Lalibela hotels.",
          style: GoogleFonts.inter(
            fontSize: 13,
            color: _cream.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String label, {String? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.06,
              color: _cream.withValues(alpha: 0.42),
            ),
          ),
          if (trailing != null)
            Text(
              trailing,
              style: GoogleFonts.inter(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                color: _gold,
              ),
            ),
        ],
      ),
    );
  }

  Widget _photoGrid() {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: [
        _photoTile(filled: true, cover: true),
        _photoTile(filled: true),
        _photoTile(filled: true),
        _photoTile(filled: false),
        _photoTile(filled: false),
        _photoTile(filled: false),
      ],
    );
  }

  Widget _photoTile({required bool filled, bool cover = false}) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: filled ? const Color(0xFF3A2A1A) : Colors.transparent,
              border: filled
                  ? null
                  : Border.all(
                      color: _cream.withValues(alpha: 0.25),
                      width: 1.5,
                    ),
            ),
            child: Center(
              child: Icon(
                filled ? Icons.photo_camera_outlined : Icons.add,
                color: _cream.withValues(alpha: filled ? 0.5 : 0.8),
                size: filled ? 22 : 18,
              ),
            ),
          ),
        ),
        if (cover)
          Positioned(
            bottom: 5,
            left: 5,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                'Cover',
                style: GoogleFonts.inter(
                  fontSize: 8,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF15120E),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _textField(TextEditingController controller, String hint,
      {IconData? trailingIcon}) {
    return _glassBox(
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w600, color: _cream),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(color: _cream.withValues(alpha: 0.35)),
                border: InputBorder.none,
              ),
            ),
          ),
          if (trailingIcon != null)
            Icon(trailingIcon, color: _cream.withValues(alpha: 0.4), size: 16),
        ],
      ),
    );
  }

  Widget _textArea(TextEditingController controller) {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: TextField(
        controller: controller,
        maxLines: 4,
        style: GoogleFonts.inter(
            fontSize: 13, fontWeight: FontWeight.w500, color: _cream, height: 1.5),
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }

  Widget _starRow() {
    return Row(
      children: List.generate(5, (i) {
        final filled = i < _starRating;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => setState(() => _starRating = i + 1),
            child: _glassBox(
              padding: const EdgeInsets.all(10),
              child: Icon(
                filled ? Icons.star : Icons.star_border,
                color: _gold,
                size: 18,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _amenityGrid() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _allAmenities.map((a) {
        final selected = _selectedAmenities.contains(a);
        return GestureDetector(
          onTap: () => setState(() {
            selected ? _selectedAmenities.remove(a) : _selectedAmenities.add(a);
          }),
          child: _glassBox(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            border: selected ? Border.all(color: _gold, width: 1.5) : null,
            child: Text(
              a,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected ? _cream : _cream.withValues(alpha: 0.7),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _priceField() {
    return _glassBox(
      child: Row(
        children: [
          Text('ETB',
              style: GoogleFonts.inter(
                  fontSize: 13, fontWeight: FontWeight.w800, color: _cream.withValues(alpha: 0.5))),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              style: GoogleFonts.fraunces(
                  fontSize: 20, fontWeight: FontWeight.w700, color: _cream),
              decoration: const InputDecoration(border: InputBorder.none),
            ),
          ),
          Text('/ night',
              style: GoogleFonts.inter(
                  fontSize: 11, fontWeight: FontWeight.w600, color: _cream.withValues(alpha: 0.5))),
        ],
      ),
    );
  }

  Widget _policyCard() {
    return _glassBox(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.access_time, color: _gold, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Free cancellation up to 24h before check-in',
                    style: GoogleFonts.inter(
                        fontSize: 12.5, fontWeight: FontWeight.w800, color: _cream)),
                const SizedBox(height: 4),
                Text('A one-night charge applies for cancellations inside 24 hours or no-shows.',
                    style: GoogleFonts.inter(
                        fontSize: 11.5, color: _cream.withValues(alpha: 0.6))),
                const SizedBox(height: 8),
                Text('Platform fee: 10% + 15% VAT on commission · Payout 48h after check-in',
                    style: GoogleFonts.inter(
                        fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
                const SizedBox(height: 6),
                Text('Change policy',
                    style: GoogleFonts.inter(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: _gold,
                        decoration: TextDecoration.underline)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _roomRow(Map<String, String> room) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _glassBox(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(room['name']!,
                      style: GoogleFonts.inter(
                          fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                  const SizedBox(height: 2),
                  Text(room['meta']!,
                      style: GoogleFonts.inter(
                          fontSize: 11.5, color: _cream.withValues(alpha: 0.6))),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: _cream.withValues(alpha: 0.6), size: 18),
          ],
        ),
      ),
    );
  }

  Widget _addRoomButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _roomTypes.add({
            'name': 'New Room Type',
            'meta': 'ETB 0/night · 0 rooms · Sleeps 2',
          });
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _gold.withValues(alpha: 0.5), width: 1.5, style: BorderStyle.solid),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add, color: _gold, size: 14),
            const SizedBox(width: 8),
            Text('Add room type',
                style: GoogleFonts.inter(
                    fontSize: 12.5, fontWeight: FontWeight.w700, color: _gold)),
          ],
        ),
      ),
    );
  }

  Widget _bottomButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              side: BorderSide(color: _cream.withValues(alpha: 0.25), width: 1.5),
            ),
            child: Text('Save Draft',
                style: GoogleFonts.inter(
                    fontSize: 13.5, fontWeight: FontWeight.w800, color: _cream)),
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
                Text('Publish Listing',
                    style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF15120E))),
                const SizedBox(width: 6),
                const Icon(Icons.arrow_forward, size: 14, color: Color(0xFF15120E)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---- Shared glass helper ----

  Widget _glassBox({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    BoxBorder? border,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding,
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

  Widget _glassCircleButton({required IconData icon, required VoidCallback onTap}) {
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
            child: Icon(icon, color: _cream, size: 15),
          ),
        ),
      ),
    );
  }

  Widget _glassPill(String text, {bool dim = false, bool dotted = false}) {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotted) ...[
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: dim ? 10.5 : 10.5,
              fontWeight: FontWeight.w700,
              color: dim ? _cream.withValues(alpha: 0.6) : _cream,
            ),
          ),
        ],
      ),
    );
  }
}