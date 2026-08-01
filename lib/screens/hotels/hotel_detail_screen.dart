import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/hotel.dart';
class HotelDetailScreen extends ConsumerStatefulWidget {
  final String hotelId;
  const HotelDetailScreen({super.key, required this.hotelId});

  @override
  ConsumerState<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends ConsumerState<HotelDetailScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);

  late Hotel hotel;

  @override
  void initState() {
    super.initState();
    hotel = mockHotels.firstWhere(
      (h) => h.id == widget.hotelId,
      orElse: () => mockHotels.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _gallery(),
                Transform.translate(
                  offset: const Offset(0, -22),
                  child: _sheet(),
                ),
              ],
            ),
          ),
          Positioned(
            left: 14, right: 14, bottom: 14,
            child: _bookBar(),
          ),
        ],
      ),
    );
  }

  Widget _gallery() {
    return Container(
      height: 260,
      decoration: const BoxDecoration(color: Color(0xFF3A2E5A)),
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
                  _circleBtn(Icons.favorite, () {}, iconColor: _gold),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheet() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36, height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hotel.name,
                        style: GoogleFonts.fraunces(fontStyle: FontStyle.italic, fontSize: 21, fontWeight: FontWeight.w600, color: _cream)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(color: _gold.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(100)),
                      child: Text('Verified business',
                          style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w800, color: _gold)),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${hotel.rating}',
                      style: GoogleFonts.fraunces(fontSize: 20, fontWeight: FontWeight.w700, color: _gold)),
                  Text('${hotel.reviewCount} reviews',
                      style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.6))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 13, color: _cream.withValues(alpha: 0.5)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(hotel.address,
                    style: GoogleFonts.inter(fontSize: 12, color: _cream.withValues(alpha: 0.6))),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _statCard(Icons.verified_outlined, 'Free cancel'),
              const SizedBox(width: 8),
              _statCard(Icons.event_available_outlined, 'Instant confirm'),
              const SizedBox(width: 8),
              _statCard(Icons.shield_outlined, 'KYC verified'),
            ],
          ),
          const SizedBox(height: 22),
          Text('About', style: GoogleFonts.fraunces(fontSize: 16.5, fontWeight: FontWeight.w600, color: _cream)),
          const SizedBox(height: 10),
          Text(hotel.description,
              style: GoogleFonts.inter(fontSize: 13, height: 1.6, color: _cream.withValues(alpha: 0.6))),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Amenities', style: GoogleFonts.fraunces(fontSize: 16.5, fontWeight: FontWeight.w600, color: _cream)),
              Text('See all', style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w700, color: _gold)),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16, runSpacing: 10,
            children: hotel.amenities.map((a) => SizedBox(
              width: (MediaQuery.of(context).size.width - 44 - 16) / 2,
              child: Row(
                children: [
                  Icon(_amenityIcon(a), size: 16, color: _cream.withValues(alpha: 0.7)),
                  const SizedBox(width: 9),
                  Expanded(child: Text(a, style: GoogleFonts.inter(fontSize: 12, color: _cream.withValues(alpha: 0.85)))),
                ],
              ),
            )).toList(),
          ),
          const SizedBox(height: 22),
          Text('Choose a room', style: GoogleFonts.fraunces(fontSize: 16.5, fontWeight: FontWeight.w600, color: _cream)),
          const SizedBox(height: 12),
          ...hotel.rooms.map(_roomCard),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Reviews', style: GoogleFonts.fraunces(fontSize: 16.5, fontWeight: FontWeight.w600, color: _cream)),
              GestureDetector(
                onTap: () => context.push('/reviews/hotel/${hotel.id}'),
                child: Text('See all ${hotel.reviewCount}', style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w700, color: _gold)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _reviewSummary(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  IconData _amenityIcon(String amenity) {
    switch (amenity) {
      case 'Free WiFi': return Icons.wifi;
      case 'Parking': return Icons.local_parking_outlined;
      case 'Breakfast included': return Icons.free_breakfast_outlined;
      case 'Pool': return Icons.pool_outlined;
      case 'Air conditioning': return Icons.ac_unit_outlined;
      case 'Pet friendly': return Icons.pets_outlined;
      default: return Icons.check_circle_outline;
    }
  }

  Widget _statCard(IconData icon, String label) {
    return Expanded(
      child: _glassBox(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Icon(icon, size: 16, color: _gold),
            const SizedBox(height: 6),
            Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: _cream), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _roomCard(Room room) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _glassBox(
        child: Row(
          children: [
            Container(width: 76, height: 76, decoration: BoxDecoration(color: const Color(0xFF3A3F2E), borderRadius: BorderRadius.circular(12))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(room.name, style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w700, color: _cream)),
                  const SizedBox(height: 2),
                  Text('Sleeps ${room.sleeps} · ${room.roomsAvailable} rooms left',
                      style: GoogleFonts.inter(fontSize: 11, color: _cream.withValues(alpha: 0.6))),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(text: TextSpan(children: [
                        TextSpan(text: 'ETB ${room.pricePerNight.toStringAsFixed(0)}',
                            style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w700, color: _cream)),
                        TextSpan(text: ' /night', style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.6))),
                      ])),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
                        decoration: BoxDecoration(color: _gold.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(100)),
                        child: Text('Select', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w800, color: _gold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reviewSummary() {
    return _glassBox(
      child: Row(
        children: [
          Column(
            children: [
              Text('${hotel.rating}', style: GoogleFonts.fraunces(fontSize: 38, fontWeight: FontWeight.w700, color: _gold)),
              const SizedBox(height: 6),
              Row(children: List.generate(5, (i) => Icon(
                i < hotel.rating.round() ? Icons.star : Icons.star_border,
                size: 11, color: _gold,
              ))),
              const SizedBox(height: 4),
              Text('${hotel.reviewCount} reviews', style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.42))),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [5, 4, 3, 2, 1].map((star) {
                final pct = star == 5 ? 0.78 : star == 4 ? 0.15 : star == 3 ? 0.04 : star == 2 ? 0.02 : 0.01;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    children: [
                      SizedBox(width: 10, child: Text('$star', style: GoogleFonts.inter(fontSize: 9.5, color: _cream.withValues(alpha: 0.42)))),
                      const SizedBox(width: 6),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 5,
                            backgroundColor: Colors.white.withValues(alpha: 0.1),
                            valueColor: const AlwaysStoppedAnimation(_gold),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bookBar() {
    return _glassBox(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(text: TextSpan(children: [
                  TextSpan(text: 'ETB ${hotel.pricePerNight.toStringAsFixed(0)}',
                      style: GoogleFonts.fraunces(fontSize: 19, fontWeight: FontWeight.w700, color: _gold)),
                  TextSpan(text: ' /night', style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.6))),
                ])),
                Text('Free cancellation until Sep 11', style: GoogleFonts.inter(fontSize: 10, color: _cream.withValues(alpha: 0.42))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(color: _gold.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(100)),
            child: GestureDetector(
              onTap: () => context.push('/booking/${hotel.id}'),
              child: Row(
                children: [
                  Text('Book Now', style: GoogleFonts.inter(fontSize: 13.5, fontWeight: FontWeight.w800, color: const Color(0xFF15120E))),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, size: 13, color: Color(0xFF15120E)),
                ],
              ),
            ),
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

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: child,
        ),
      ),
    );
  }
}