import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/video.dart';
import '../../providers/auth_provider.dart';
import '../../router/app_router.dart';
import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

enum FeedTab { following, forYou, nearby }

class VideoFeedScreen extends ConsumerStatefulWidget {
  const VideoFeedScreen({super.key});

  @override
  ConsumerState<VideoFeedScreen> createState() => _VideoFeedScreenState();
}

class _VideoFeedScreenState extends ConsumerState<VideoFeedScreen> {
  static const _cream = AppColors.cream;
  static const _gold = AppColors.accent;

  FeedTab _tab = FeedTab.forYou;
  final Set<int> _liked = {};
  final Set<int> _saved = {};
  int _currentIndex = 0;
  late final PageController _pageController;

  /// Tracks whether the sign-in prompt has been shown this session.
  /// Once shown (and dismissed), it won't auto-trigger again.
  bool _promptShown = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final video = mockVideos[_currentIndex];

    // Always dark — full-bleed media chrome (like TikTok/Reels).
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Video pages (ONLY background + scrims + per-video info) ────────
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: mockVideos.length,
            onPageChanged: (i) {
              setState(() => _currentIndex = i);
              // Show sign-in prompt after 3 swipes if guest and not yet shown.
              if (!_promptShown &&
                  i >= 3 &&
                  ref.read(userStateProvider) == UserState.guest) {
                _promptShown = true;
                // Post-frame so the page-change animation completes first.
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) showSignInSheet(context, ref);
                });
              }
            },
            itemBuilder: (context, index) => _videoPage(mockVideos[index]),
          ),

          // ── Persistent chrome — rendered ONCE, never scrolls ────────────

          // Feed tabs (top centre)
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 4),
                _feedTabs(),
              ],
            ),
          ),

          // Search icon (top right)
          Positioned(
            top: MediaQuery.of(context).padding.top + 52,
            right: 20,
            child: _searchIcon(),
          ),

          // Action rail (right side)
          Positioned(
            right: 16,
            bottom: 158,
            child: _actionRail(video, _currentIndex),
          ),

          // Feed info — creator + caption + location (bottom left)
          Positioned(
            left: 20,
            right: 76,
            bottom: 118,
            child: _feedInfo(video),
          ),

          // Bottom nav capsule
          Positioned(
            left: 18,
            right: 18,
            bottom: MediaQuery.of(context).padding.bottom + 20,
            child: _bottomNav(context),
          ),
        ],
      ),
    );
  }

  // ── Per-page content: video + scrims only ─────────────────────────────────

  Widget _videoPage(VideoItem video) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Video background placeholder (real video player swaps in here)
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-0.4, -0.6),
              radius: 1.3,
              colors: [_gold.withValues(alpha: 0.28), Colors.transparent],
            ),
          ),
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF3A2E22), Color(0xFF1A140E), Color(0xFF0D0A07)],
              ),
            ),
          ),
        ),
        // Top scrim
        Positioned(
          top: 0, left: 0, right: 0, height: 160,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black.withValues(alpha: 0.5), Colors.transparent],
              ),
            ),
          ),
        ),
        // Bottom scrim
        Positioned(
          bottom: 0, left: 0, right: 0, height: 280,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withValues(alpha: 0.65), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Feed tabs ─────────────────────────────────────────────────────────────

  Widget _feedTabs() {
    Widget tab(String label, FeedTab value) {
      final active = _tab == value;
      return GestureDetector(
        onTap: () => setState(() => _tab = value),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          child: Column(
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: active ? _cream : _cream.withValues(alpha: 0.5),
                ),
              ),
              const SizedBox(height: 3),
              if (active)
                Transform.rotate(
                  angle: 0.785398, // 45° brand diamond
                  child: Container(width: 5, height: 5, color: _gold),
                ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        tab('Following', FeedTab.following),
        const SizedBox(width: 10),
        tab('For You', FeedTab.forYou),
        const SizedBox(width: 10),
        tab('Nearby', FeedTab.nearby),
      ],
    );
  }

  Widget _searchIcon() {
    return GestureDetector(
      onTap: () {},
      child: const Icon(
        Icons.search,
        color: _cream,
        size: 20,
        shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
      ),
    );
  }

  // ── Action rail ───────────────────────────────────────────────────────────

  Widget _actionRail(VideoItem video, int index) {
    final liked = _liked.contains(index);
    final saved = _saved.contains(index);

    Widget iconCol({required Widget child, String? label, Color labelColor = _cream}) {
      return Column(
        children: [
          child,
          if (label != null) ...[
            const SizedBox(height: 5),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: labelColor,
                shadows: const [Shadow(color: Colors.black54, blurRadius: 4)],
              ),
            ),
          ],
        ],
      );
    }

    return Column(
      children: [
        // Like
        GestureDetector(
          onTap: () => setState(() => liked ? _liked.remove(index) : _liked.add(index)),
          child: iconCol(
            child: Icon(
              liked ? Icons.favorite : Icons.favorite_border,
              color: liked ? _gold : _cream,
              size: 27,
              shadows: const [Shadow(color: Colors.black54, blurRadius: 5)],
            ),
            label: '${video.likes + (liked ? 1 : 0)}',
          ),
        ),
        const SizedBox(height: 24),
        // Comment
        GestureDetector(
          onTap: () {},
          child: iconCol(
            child: const Icon(
              Icons.chat_bubble_outline,
              color: _cream,
              size: 25,
              shadows: [Shadow(color: Colors.black54, blurRadius: 5)],
            ),
            label: '${video.comments}',
          ),
        ),
        const SizedBox(height: 24),
        // Share
        GestureDetector(
          onTap: () {},
          child: iconCol(
            child: const Icon(
              Icons.send_outlined,
              color: _cream,
              size: 24,
              shadows: [Shadow(color: Colors.black54, blurRadius: 5)],
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Save
        GestureDetector(
          onTap: () => setState(() => saved ? _saved.remove(index) : _saved.add(index)),
          child: iconCol(
            child: Icon(
              saved ? Icons.bookmark : Icons.bookmark_border,
              color: _cream,
              size: 24,
              shadows: const [Shadow(color: Colors.black54, blurRadius: 5)],
            ),
          ),
        ),
        const SizedBox(height: 24),
        // CTA — routes based on ctaType
        GestureDetector(
          onTap: () => _handleCta(context, video),
          child: Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFF0C169), _gold, Color(0xFFC98F30)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _gold.withValues(alpha: 0.5),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Icon(
                  _ctaIcon(video.ctaType),
                  color: AppColors.darkOnAccent,
                  size: 20,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                video.ctaLabel,
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: _gold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _ctaIcon(VideoCtaType type) {
    switch (type) {
      case VideoCtaType.bookHotel:
        return Icons.hotel_outlined;
      case VideoCtaType.viewMenu:
        return Icons.restaurant_menu_outlined;
      case VideoCtaType.getTickets:
        return Icons.confirmation_number_outlined;
    }
  }

  void _handleCta(BuildContext context, VideoItem video) {
    final id = video.linkedEntityId;
    if (id == null) return;
    switch (video.ctaType) {
      case VideoCtaType.bookHotel:
        context.push('/hotel/$id');
      case VideoCtaType.viewMenu:
        context.push('/restaurant/$id');
      case VideoCtaType.getTickets:
        context.push('/event/$id');
    }
  }

  // ── Feed info (creator + caption + location) ──────────────────────────────

  Widget _feedInfo(VideoItem video) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [_gold, Color(0xFFC47F2A)]),
              ),
              child: Center(
                child: Text(
                  video.creatorInitials,
                  style: GoogleFonts.fraunces(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkOnAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                video.creatorHandle,
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (video.verified) ...[
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: _gold.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  'Verified',
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkOnAccent,
                  ),
                ),
              ),
            ],
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 1.3),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                'Follow',
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          video.caption,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.white,
            height: 1.5,
            shadows: const [Shadow(color: Colors.black38, blurRadius: 4)],
          ),
        ),
        const SizedBox(height: 8),
        GlassContainer(
          borderRadius: AppRadii.pillBorder,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on_outlined, size: 11, color: Colors.white),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  video.location,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Bottom navigation ─────────────────────────────────────────────────────

  Widget _bottomNav(BuildContext context) {
    Widget capsuleHalf(List<Widget> items) {
      return Expanded(
        child: GlassContainer(
          height: 60,
          borderRadius: AppRadii.pillBorder,
          blurSigma: 18,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items,
          ),
        ),
      );
    }

    Widget navItem(IconData icon, String label, {bool active = false, VoidCallback? onTap}) {
      final color = active ? _gold : _cream.withValues(alpha: 0.45);
      return GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 19, color: color),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.inter(fontSize: 8.5, fontWeight: FontWeight.w700, color: color)),
          ],
        ),
      );
    }

    return Row(
      children: [
        capsuleHalf([
          navItem(
            Icons.explore_outlined,
            'Discover',
            onTap: () => context.go(AppRoutes.discoverHome),
          ),
          navItem(Icons.play_circle_outline, 'Feed', active: true),
        ]),
        // Gold "+" upload button
        GestureDetector(
          onTap: () => context.push(AppRoutes.videoUpload),
          child: Container(
            width: 52,
            height: 52,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFFF0C169), _gold, Color(0xFFC98F30)],
              ),
              border: Border.all(color: AppColors.darkBg, width: 3),
              boxShadow: [
                BoxShadow(
                  color: _gold.withValues(alpha: 0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(Icons.add, color: AppColors.darkOnAccent, size: 20),
          ),
        ),
        capsuleHalf([
          navItem(Icons.calendar_today_outlined, 'Bookings', onTap: () {}),
          navItem(Icons.person_outline, 'Profile', onTap: () {}),
        ]),
      ],
    );
  }
}
