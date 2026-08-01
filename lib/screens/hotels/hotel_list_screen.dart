import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/hotel.dart';

class HotelListScreen extends ConsumerStatefulWidget {
  const HotelListScreen({super.key});

  @override
  ConsumerState<HotelListScreen> createState() => _HotelListScreenState();
}

class _HotelListScreenState extends ConsumerState<HotelListScreen> {
  static const _gold = Color(0xFFE3A93F);
  static const _bgDark = Color(0xFF0A0A0A);
  static const _cream = Color(0xFFF4EEE0);

  final Set<String> _favorited = {};
  int _selectedFilter = 0;
  final _filters = const ['All', 'Free cancellation', 'Pool', 'Breakfast included', 'Under ETB 3,000'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20, right: 20, top: 8,
            bottom: MediaQuery.of(context).padding.bottom + 36,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _circleBtn(Icons.arrow_back, () => context.pop()),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _glassBox(
                      child: Row(
                        children: [
                          Icon(Icons.search, color: _cream.withValues(alpha: 0.5), size: 15),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Lalibela',
                                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: _cream)),
                                Text('Sep 12-15 · 2 guests · 1 room',
                                    style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.6))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _circleBtn(Icons.tune, () {}),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final selected = i == _selectedFilter;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilter = i),
                      child: _glassBox(
                        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                        color: selected ? _gold : null,
                        child: Text(_filters[i],
                            style: GoogleFonts.inter(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: selected ? const Color(0xFF15120E) : _cream)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${mockHotels.length} hotels in Lalibela',
                      style: GoogleFonts.inter(fontSize: 12, color: _cream.withValues(alpha: 0.6))),
                  Text('Price ↓', style: GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w700, color: _cream)),
                ],
              ),
              const SizedBox(height: 14),
              ...mockHotels.map(_hotelCard),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hotelCard(Hotel hotel) {
    final favorited = _favorited.contains(hotel.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        onTap: () => context.go('/hotel/${hotel.id}'),
        child: _glassBox(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 140,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4A3320),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                    ),
                  ),
                  Positioned(
                    top: 10, right: 10,
                    child: GestureDetector(
                      onTap: () => setState(() {
                        favorited ? _favorited.remove(hotel.id) : _favorited.add(hotel.id);
                      }),
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.black.withValues(alpha: 0.35),
                        child: Icon(favorited ? Icons.favorite : Icons.favorite_border,
                            color: favorited ? _gold : Colors.white, size: 15),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(hotel.name,
                            style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w600, color: _cream)),
                        Row(
                          children: [
                            const Icon(Icons.star, color: _gold, size: 13),
                            const SizedBox(width: 3),
                            Text('${hotel.rating}',
                                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800, color: _gold)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(hotel.address, style: GoogleFonts.inter(fontSize: 11.5, color: _cream.withValues(alpha: 0.6))),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text: 'ETB ${hotel.pricePerNight.toStringAsFixed(0)}',
                                style: GoogleFonts.fraunces(fontSize: 18, fontWeight: FontWeight.w700, color: _cream)),
                            TextSpan(
                                text: ' /night',
                                style: GoogleFonts.inter(fontSize: 10.5, color: _cream.withValues(alpha: 0.6))),
                          ]),
                        ),
                        Text('${hotel.reviewCount} reviews',
                            style: GoogleFonts.inter(
                                fontSize: 10.5, fontWeight: FontWeight.w700, color: _gold, decoration: TextDecoration.underline)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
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
            child: Icon(icon, color: _cream, size: 16),
          ),
        ),
      ),
    );
  }

  Widget _glassBox({required Widget child, EdgeInsetsGeometry? padding, Color? color}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: padding ?? const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color ?? Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(22),
            border: color == null ? Border.all(color: Colors.white.withValues(alpha: 0.22)) : null,
          ),
          child: child,
        ),
      ),
    );
  }
}