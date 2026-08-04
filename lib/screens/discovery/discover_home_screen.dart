import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/models.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 17 — Discover Home (`17 dicover home.HTML`).
class DiscoverHomeScreen extends StatefulWidget {
  const DiscoverHomeScreen({super.key});

  @override
  State<DiscoverHomeScreen> createState() => _DiscoverHomeScreenState();
}

class _DiscoverHomeScreenState extends State<DiscoverHomeScreen> {
  int _selectedCategory = 0;
  final Set<String> _favorited = {};

  static const _categories = [
    _Category('Hotels', _CatIcon.hotels),
    _Category('Cafes', _CatIcon.cafes),
    _Category('Restaurants', _CatIcon.restaurants),
    _Category('Events', _CatIcon.events),
    _Category('Flights', _CatIcon.flights),
    _Category('Tours', _CatIcon.tours),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = onSurface.withValues(alpha: 0.6);
    final faint = onSurface.withValues(alpha: 0.42);

    return Scaffold(
      body: AmbientGradientBackground(
        child: Stack(
          children: [
            // Scrollable content
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      _topRow(context, onSurface, dim, faint),
                      const SizedBox(height: 18),
                      _searchBar(context, dim),
                      const SizedBox(height: 22),
                      _categoryScroll(context, onSurface, dim),
                      const SizedBox(height: 24),
                      _promoCard(context),
                      const SizedBox(height: 2),
                      _hotelsSection(context, onSurface, dim, isDark),
                      const SizedBox(height: 26),
                      _eventsSection(context, onSurface, dim),
                      const SizedBox(height: 26),
                      _restaurantsSection(context, onSurface, dim, isDark),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
            // Persistent bottom nav
            Positioned(
              left: 18,
              right: 18,
              bottom: MediaQuery.of(context).padding.bottom + 20,
              child: _bottomNav(context),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top row: greeting + notification/mail icons ──────────────────────────

  Widget _topRow(BuildContext context, Color onSurface, Color dim, Color faint) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning',
              style: GoogleFonts.inter(fontSize: 11.5, color: faint),
            ),
            Text(
              'Selam 👋',
              style: GoogleFonts.fraunces(
                fontStyle: FontStyle.italic,
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: onSurface,
              ),
            ),
          ],
        ),
        Row(
          children: [
            _iconBtn(
              context,
              child: Stack(
                children: [
                  Icon(Icons.notifications_outlined, size: 15, color: onSurface),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              onTap: () => _showNotificationsModal(context),
            ),
            const SizedBox(width: 8),
            _iconBtn(
              context,
              child: Icon(Icons.mail_outline, size: 15, color: onSurface),
              onTap: () => _showMessagesModal(context),
            ),
          ],
        ),
      ],
    );
  }

  // ── Search bar ────────────────────────────────────────────────────────────

  Widget _searchBar(BuildContext context, Color dim) {
    return GlassContainer(
      borderRadius: AppRadii.pillBorder,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      onTap: () => context.pushNamed('search'),
      child: Row(
        children: [
          Icon(Icons.search, size: 15, color: dim),
          const SizedBox(width: 9),
          Flexible(
            child: Text(
              'Search hotels, restaurants, events...',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: dim,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ── Category scroll ───────────────────────────────────────────────────────

  Widget _categoryScroll(BuildContext context, Color onSurface, Color dim) {
    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final active = i == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedCategory = i);
              if (i == 0) context.pushNamed('hotel-list');
              if (i == 1 || i == 2 || i == 5) context.pushNamed('search');
              if (i == 3) context.push('/event/e1');
              if (i == 4) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Ethiopian Airlines Flight Demo: ADD ↔ LLI (Daily flights available)',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: SizedBox(
              width: 64,
              child: Column(
                children: [
                  GlassContainer(
                    width: 60,
                    height: 60,
                    borderRadius: BorderRadius.circular(20),
                    child: Center(
                      child: _CatIconPainter(
                        type: cat.icon,
                        color: active ? AppColors.accent : onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cat.label,
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: active ? onSurface : onSurface.withValues(alpha: 0.6),
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Promo banner ──────────────────────────────────────────────────────────

  Widget _promoCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.cardLg),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x47E3A93F), Color(0x8C3C2814)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: AppRadii.pillBorder,
            ),
            child: Text(
              'TIMKAT SEASON',
              style: GoogleFonts.inter(
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                color: AppColors.cream,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Save 15% on\nGonder stays',
            style: GoogleFonts.fraunces(
              fontStyle: FontStyle.italic,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Book before Sep 30 for the Timkat festival week.',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => context.pushNamed('hotel-list'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: AppRadii.pillBorder,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Explore deals',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkOnAccent,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, size: 12, color: AppColors.darkOnAccent),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Popular hotels ────────────────────────────────────────────────────────

  Widget _hotelsSection(BuildContext context, Color onSurface, Color dim, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHead(
          context,
          title: 'Popular hotels',
          onSeeAll: () => context.pushNamed('hotel-list'),
          onSurface: onSurface,
        ),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: mockHotels.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _hotelCard(context, mockHotels[i], onSurface, dim),
          ),
        ),
      ],
    );
  }

  Widget _hotelCard(BuildContext context, Hotel hotel, Color onSurface, Color dim) {
    final favorited = _favorited.contains(hotel.id);
    return GestureDetector(
      onTap: () => context.push('/hotel/${hotel.id}'),
      child: GlassContainer(
        width: 158,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                hotel.coverPath != null
                    ? ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
                        child: Image.asset(hotel.coverPath!, height: 100, width: double.infinity, fit: BoxFit.cover),
                      )
                    : Container(
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF4A3320), Color(0xFF2A1D12)],
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadii.card),
                          ),
                        ),
                        child: const Center(child: Icon(Icons.image_not_supported, color: Colors.white24, size: 24)),
                      ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.9),
                      borderRadius: AppRadii.pillBorder,
                    ),
                    child: Text(
                      'Verified',
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkOnAccent,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() {
                      favorited ? _favorited.remove(hotel.id) : _favorited.add(hotel.id);
                    }),
                    child: GlassContainer(
                      width: 24,
                      height: 24,
                      borderRadius: BorderRadius.circular(AppRadii.avatar),
                      child: Center(
                        child: Icon(
                          favorited ? Icons.favorite : Icons.favorite_border,
                          size: 11,
                          color: favorited ? AppColors.accent : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 10, 11, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 9, color: AppColors.accent),
                      const SizedBox(width: 3),
                      Text(
                        '${hotel.rating} · ${hotel.location}',
                        style: GoogleFonts.inter(fontSize: 10, color: dim),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: 'ETB ${hotel.pricePerNight.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      TextSpan(
                        text: ' /night',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          color: dim,
                        ),
                      ),
                    ]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Upcoming events ───────────────────────────────────────────────────────

  Widget _eventsSection(BuildContext context, Color onSurface, Color dim) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHead(
          context,
          title: 'Upcoming events',
          onSeeAll: () => context.push('/event/e1'),
          onSurface: onSurface,
        ),
        SizedBox(
          height: 176,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: mockEvents.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) => _eventMiniCard(context, mockEvents[i], onSurface, dim),
          ),
        ),
      ],
    );
  }

  Widget _eventMiniCard(BuildContext context, HospitalityEvent event, Color onSurface, Color dim) {
    return GestureDetector(
      onTap: () => context.push('/event/${event.id}'),
      child: GlassContainer(
        width: 158,
        height: 176,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image strip — 68 px
            event.coverPath != null
                ? ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
                    child: Image.asset(
                      event.coverPath!,
                      height: 68,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _eventPlaceholder(),
                    ),
                  )
                : _eventPlaceholder(),
            // Text section — fills remaining 108 px
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 8, 11, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date chip
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            event.month,
                            style: GoogleFonts.inter(
                              fontSize: 6.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.accent,
                            ),
                          ),
                          Text(
                            '${event.day}',
                            style: GoogleFonts.fraunces(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    // Name — clamped to 2 lines
                    Text(
                      event.name,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: onSurface,
                        height: 1.25,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    // Price + time
                    Text(
                      '${event.priceLabel} · ${event.timeLabel}',
                      style: GoogleFonts.inter(fontSize: 9.5, color: dim),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventPlaceholder() {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3A3520), Color(0xFF1D1A0C)],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
      ),
      child: const Center(child: Icon(Icons.event, color: Colors.white24, size: 22)),
    );
  }

  // ── Trending restaurants ──────────────────────────────────────────────────

  Widget _restaurantsSection(BuildContext context, Color onSurface, Color dim, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHead(
          context,
          title: 'Trending restaurants',
          onSeeAll: () => context.pushNamed('search'),
          onSurface: onSurface,
        ),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: mockRestaurants.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _restaurantCard(context, mockRestaurants[i], onSurface, dim),
          ),
        ),
      ],
    );
  }

  Widget _restaurantCard(BuildContext context, Restaurant restaurant, Color onSurface, Color dim) {
    final favorited = _favorited.contains(restaurant.id);
    return GestureDetector(
      onTap: () => context.push('/restaurant/${restaurant.id}'),
      child: GlassContainer(
        width: 158,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                restaurant.coverPath != null
                    ? ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
                        child: Image.asset(restaurant.coverPath!, height: 100, width: double.infinity, fit: BoxFit.cover),
                      )
                    : Container(
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF4A2F20), Color(0xFF20140C)],
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadii.card),
                          ),
                        ),
                        child: const Center(child: Icon(Icons.image_not_supported, color: Colors.white24, size: 24)),
                      ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() {
                      favorited ? _favorited.remove(restaurant.id) : _favorited.add(restaurant.id);
                    }),
                    child: GlassContainer(
                      width: 24,
                      height: 24,
                      borderRadius: BorderRadius.circular(AppRadii.avatar),
                      child: Center(
                        child: Icon(
                          favorited ? Icons.favorite : Icons.favorite_border,
                          size: 11,
                          color: favorited ? AppColors.accent : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 10, 11, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 9, color: AppColors.accent),
                      const SizedBox(width: 3),
                      Text(
                        '${restaurant.rating} · ${restaurant.cuisine}',
                        style: GoogleFonts.inter(fontSize: 10, color: dim),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: 'ETB ${restaurant.avgPrice.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: onSurface,
                        ),
                      ),
                      TextSpan(
                        text: ' avg',
                        style: GoogleFonts.inter(fontSize: 9, color: dim),
                      ),
                    ]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Section header ────────────────────────────────────────────────────────

  Widget _sectionHead(
    BuildContext context, {
    required String title,
    required VoidCallback onSeeAll,
    required Color onSurface,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.fraunces(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: onSurface,
            ),
          ),
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              'See all',
              style: GoogleFonts.inter(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared icon button (glass circle) ─────────────────────────────────────

  Widget _iconBtn(BuildContext context, {required Widget child, required VoidCallback onTap}) {
    return GlassContainer(
      width: 38,
      height: 38,
      borderRadius: BorderRadius.circular(AppRadii.avatar),
      onTap: onTap,
      child: Center(child: child),
    );
  }

  // ── Bottom navigation bar ─────────────────────────────────────────────────

  Widget _bottomNav(BuildContext context) {
    Widget capsuleHalf(List<Widget> items) {
      return Expanded(
        child: GlassContainer(
          height: 60,
          borderRadius: AppRadii.pillBorder,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items,
          ),
        ),
      );
    }

    Widget navItem(IconData icon, String label, {bool active = false, VoidCallback? onTap}) {
      final color = active ? AppColors.accent : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45);
      return GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 19, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(fontSize: 8.5, fontWeight: FontWeight.w700, color: color),
            ),
            if (active) ...[
              const SizedBox(height: 2),
              Transform.rotate(
                angle: 0.785398, // 45° diamond accent
                child: Container(width: 4, height: 4, color: AppColors.accent),
              ),
            ],
          ],
        ),
      );
    }

    return Row(
      children: [
        capsuleHalf([
          navItem(Icons.explore, 'Discover', active: true),
          navItem(
            Icons.play_circle_outline,
            'Feed',
            onTap: () => context.go(AppRoutes.videoFeed),
          ),
        ]),
        // Gold "+" upload button
        GestureDetector(
          onTap: () => context.pushNamed('video-upload'),
          child: Container(
            width: 52,
            height: 52,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFFF0C169), AppColors.accent, Color(0xFFC98F30)],
              ),
              border: Border.all(
                color: Theme.of(context).scaffoldBackgroundColor,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(Icons.add, color: AppColors.darkOnAccent, size: 20),
          ),
        ),
        capsuleHalf([
          navItem(
            Icons.calendar_today_outlined,
            'Bookings',
            onTap: () => context.push('/booking/h1'),
          ),
          navItem(
            Icons.person_outline,
            'Profile',
            onTap: () => context.push('/profile-setup'),
          ),
        ]),
      ],
    );
  }

  void _showNotificationsModal(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassContainer(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Notifications',
                  style: GoogleFonts.fraunces(fontSize: 18, fontWeight: FontWeight.bold, color: onSurface),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _notifItem('Your booking at Lucy Hotel Lalibela is confirmed! 🏨', '10 mins ago', Icons.check_circle_outline),
            _notifItem('Timkat Eve celebration starts tomorrow in Gonder 🎆', '2 hrs ago', Icons.event_outlined),
            _notifItem('Special offer: 15% discount on Ben Abeba dining 🍽️', 'Yesterday', Icons.local_offer_outlined),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showMessagesModal(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassContainer(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Messages',
                  style: GoogleFonts.fraunces(fontSize: 18, fontWeight: FontWeight.bold, color: onSurface),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _notifItem('Lucy Hotel Concierge: "Selam! We have confirmed your airport shuttle."', 'Just now', Icons.chat_bubble_outline),
            _notifItem('Ben Abeba Staff: "Your table reservation for 2 is confirmed for 7 PM."', '1 hr ago', Icons.restaurant_outlined),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _notifItem(String text, String time, IconData icon) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: AppColors.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: onSurface)),
                Text(time, style: GoogleFonts.inter(fontSize: 10, color: onSurface.withValues(alpha: 0.5))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data types for category icons ─────────────────────────────────────────────

enum _CatIcon { hotels, cafes, restaurants, events, flights, tours }

class _Category {
  final String label;
  final _CatIcon icon;
  const _Category(this.label, this.icon);
}

class _CatIconPainter extends StatelessWidget {
  const _CatIconPainter({required this.type, required this.color});

  final _CatIcon type;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final IconData icon;
    switch (type) {
      case _CatIcon.hotels:
        icon = Icons.hotel_outlined;
      case _CatIcon.cafes:
        icon = Icons.local_cafe_outlined;
      case _CatIcon.restaurants:
        icon = Icons.restaurant_outlined;
      case _CatIcon.events:
        icon = Icons.event_outlined;
      case _CatIcon.flights:
        icon = Icons.flight_outlined;
      case _CatIcon.tours:
        icon = Icons.hiking_outlined;
    }
    return Icon(icon, size: 25, color: color);
  }
}
