
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';
import '../../models/hotel.dart';

class SearchResultsScreen extends StatelessWidget {
  final String query;
  const SearchResultsScreen({super.key, this.query = ''});

  @override
  Widget build(BuildContext context) {
    final q = query.isEmpty ? '' : query.toLowerCase();
    final results = mockHotels.where((h) => h.name.toLowerCase().contains(q) || h.location.toLowerCase().contains(q)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Search results', style: GoogleFonts.inter()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                if (query.isNotEmpty) Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Align(alignment: Alignment.centerLeft, child: Text('Results for "$query"', style: GoogleFonts.inter(fontSize: 13, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)))),
                ),
                Expanded(
                  child: results.isEmpty
                      ? Center(child: Text('No results', style: GoogleFonts.inter()))
                      : ListView.separated(
                          itemCount: results.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final h = results[index];
                            return _HotelCard(hotel: h, onTap: () {
                              context.push('/hotel/${Uri.encodeComponent(h.id)}');
                            });
                          },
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

class _HotelCard extends StatelessWidget {
  final Hotel hotel;
  final VoidCallback? onTap;
  const _HotelCard({required this.hotel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Row(
            children: [
              hotel.coverPath != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(hotel.coverPath!, width: 84, height: 84, fit: BoxFit.cover),
                    )
                  : Container(width: 84, height: 84, color: Colors.grey.shade300),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hotel.name, style: GoogleFonts.fraunces(fontSize: 16, fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onSurface)),
                    const SizedBox(height: 6),
                    Text(hotel.address, style: GoogleFonts.inter(fontSize: 12, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('ETB ${hotel.pricePerNight.toStringAsFixed(0)}', style: GoogleFonts.fraunces(fontSize: 14, fontWeight: FontWeight.w700)),
                        Row(children: [
                          Icon(Icons.star, size: 14, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Text('${hotel.rating} (${hotel.reviewCount})', style: GoogleFonts.inter(fontSize: 12)),
                        ]),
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
}
