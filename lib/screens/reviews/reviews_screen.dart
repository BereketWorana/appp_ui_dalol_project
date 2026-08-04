import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';

/// Screen 22 — Reviews & Ratings (`22-reviews-ratings.html`).
/// Two-panel screen: read existing reviews + write a new one.
/// Accepts [entityType] ('hotel'|'restaurant'|'event') and [entityId]
/// so the heading / mock data can be scoped to the right entity.
class ReviewsScreen extends ConsumerStatefulWidget {
  final String entityType;
  final String entityId;
  const ReviewsScreen(
      {super.key, required this.entityType, required this.entityId});

  @override
  ConsumerState<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends ConsumerState<ReviewsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  // Write-panel state
  int _starRating = 5;
  final Set<String> _selectedTags = {'Great views', 'Warm staff'};
  final _reviewCtrl = TextEditingController(
    text:
        'Stunning views and incredibly warm staff. The rooftop breakfast with fresh injera was a highlight every morning.',
  );
  int _selectedFilterIndex = 0;

  static const _filterLabels = [
    'All',
    '5 stars',
    '4 stars',
    'With photos',
    'Solo travellers',
  ];

  static const _highlightTags = [
    'Great views',
    'Clean & tidy',
    'Warm staff',
    'Good value',
    'Great breakfast',
    'Prime location',
    'Quiet & peaceful',
  ];

  static const _mockReviews = [
    _MockReview(
      initials: 'HM',
      name: 'Helen M.',
      date: 'Sep 3 · Stayed 4 nights',
      rating: 5,
      gradStart: AppColors.accent,
      gradEnd: Color(0xFFC47F2A),
      avatarPath: 'assets/images/avatars/helen_m.png',
      text:
          'Stunning views over the escarpment from our rooftop suite. The breakfast was exceptional — fresh injera and tibs every morning. Staff went out of their way to arrange transport to the rock churches at dawn. Absolutely worth every Birr.',
      helpfulCount: 24,
    ),
    _MockReview(
      initials: 'DT',
      name: 'Dawit T.',
      date: 'Aug 18 · Stayed 2 nights',
      rating: 4,
      gradStart: Color(0xFF8AC4A8),
      gradEnd: Color(0xFF4D8A6F),
      avatarPath: 'assets/images/avatars/dawit_t.png',
      text:
          'Great location, very clean. WiFi was a bit slow in the evenings but the staff were incredibly warm. The traditional coffee ceremony on the rooftop at sunset was a highlight of the whole trip.',
      helpfulCount: 11,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _reviewCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      body: AmbientGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top row
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlassBackButton(onPressed: () => context.pop()),
                    Text(
                      'Reviews',
                      style: GoogleFonts.fraunces(
                        fontStyle: FontStyle.italic,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: onSurface,
                      ),
                    ),
                    const SizedBox(width: 38),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Tab bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: GlassContainer(
                  borderRadius: AppRadii.pillBorder,
                  padding: const EdgeInsets.all(5),
                  child: TabBar(
                    controller: _tabCtrl,
                    indicator: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: AppRadii.pillBorder,
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    labelStyle: GoogleFonts.inter(
                        fontSize: 12, fontWeight: FontWeight.w700),
                    labelColor: AppColors.darkOnAccent,
                    unselectedLabelColor: onSurface.withValues(alpha: 0.5),
                    tabs: const [
                      Tab(text: 'Read reviews'),
                      Tab(text: 'Write a review'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              // Tab views
              Expanded(
                child: TabBarView(
                  controller: _tabCtrl,
                  children: [
                    _ReadPanel(
                      filterLabels: _filterLabels,
                      selectedFilterIndex: _selectedFilterIndex,
                      onFilterSelected: (i) =>
                          setState(() => _selectedFilterIndex = i),
                      reviews: _mockReviews,
                    ),
                    _WritePanel(
                      starRating: _starRating,
                      onStarTap: (i) => setState(() => _starRating = i + 1),
                      highlightTags: _highlightTags,
                      selectedTags: _selectedTags,
                      onTagToggle: (tag) => setState(() {
                        _selectedTags.contains(tag)
                            ? _selectedTags.remove(tag)
                            : _selectedTags.add(tag);
                      }),
                      reviewCtrl: _reviewCtrl,
                      onSubmit: () => context.pop(),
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

// ── Read panel ────────────────────────────────────────────────────────────

class _ReadPanel extends StatelessWidget {
  const _ReadPanel({
    required this.filterLabels,
    required this.selectedFilterIndex,
    required this.onFilterSelected,
    required this.reviews,
  });

  final List<String> filterLabels;
  final int selectedFilterIndex;
  final ValueChanged<int> onFilterSelected;
  final List<_MockReview> reviews;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final faint = onSurface.withValues(alpha: 0.42);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Score summary
          GlassContainer(
            borderRadius: BorderRadius.circular(AppRadii.card),
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('4.8',
                        style: GoogleFonts.fraunces(
                            fontSize: 52,
                            fontWeight: FontWeight.w700,
                            color: AppColors.accent,
                            height: 1)),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(
                          5,
                          (i) => Icon(
                                i < 4 ? Icons.star : Icons.star_border,
                                size: 14,
                                color: AppColors.accent,
                              )),
                    ),
                    const SizedBox(height: 4),
                    Text('241 reviews',
                        style: GoogleFonts.inter(
                            fontSize: 11, fontWeight: FontWeight.w700, color: faint)),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      _BarRow(label: '5', fraction: 0.78, color: AppColors.accent),
                      _BarRow(label: '4', fraction: 0.15, color: AppColors.accent),
                      _BarRow(label: '3', fraction: 0.04, color: AppColors.accent),
                      _BarRow(label: '2', fraction: 0.02, color: AppColors.accent),
                      _BarRow(label: '1', fraction: 0.01, color: AppColors.accent),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Filter chips
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filterLabels.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final active = i == selectedFilterIndex;
                return GestureDetector(
                  onTap: () => onFilterSelected(i),
                  child: GlassContainer(
                    borderRadius: AppRadii.pillBorder,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 9),
                    child: Text(
                      filterLabels[i],
                      style: GoogleFonts.inter(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: active
                            ? AppColors.darkOnAccent
                            : onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ...reviews.map((r) => _ReviewCard(review: r)),
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow(
      {required this.label,
      required this.fraction,
      required this.color});
  final String label;
  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final faint =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.42);
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          SizedBox(
              width: 10,
              child: Text(label,
                  style:
                      GoogleFonts.inter(fontSize: 9.5, color: faint))),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 6,
                backgroundColor:
                    Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
                valueColor: AlwaysStoppedAnimation<Color>(
                    color.withValues(alpha: 0.8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});
  final _MockReview review;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final dim = onSurface.withValues(alpha: 0.6);
    final faint = onSurface.withValues(alpha: 0.42);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        borderRadius: BorderRadius.circular(AppRadii.card),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        colors: [review.gradStart, review.gradEnd]),
                  ),
                  child: review.avatarPath != null
                      ? Image.asset(review.avatarPath!, fit: BoxFit.cover, errorBuilder: (_, _, _) => _initialsFallback(review.initials))
                      : _initialsFallback(review.initials),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(review.name,
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: onSurface)),
                      Text(review.date,
                          style: GoogleFonts.inter(
                              fontSize: 10.5, color: faint)),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 12, color: AppColors.accent),
                    const SizedBox(width: 3),
                    Text('${review.rating}.0',
                        style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.accent)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: List.generate(
                  5,
                  (i) => Icon(
                        i < review.rating ? Icons.star : Icons.star_border,
                        size: 12,
                        color: AppColors.accent,
                      )),
            ),
            const SizedBox(height: 8),
            Text(review.text,
                style:
                    GoogleFonts.inter(fontSize: 12.5, height: 1.6, color: dim)),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.thumb_up_outlined, size: 12, color: faint),
                const SizedBox(width: 6),
                Text('${review.helpfulCount} found this helpful',
                    style: GoogleFonts.inter(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: faint)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _initialsFallback(String initials) {
    return Center(
      child: Text(initials,
          style: GoogleFonts.fraunces(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.darkOnAccent)),
    );
  }
}

// ── Write panel ───────────────────────────────────────────────────────────

class _WritePanel extends StatelessWidget {
  const _WritePanel({
    required this.starRating,
    required this.onStarTap,
    required this.highlightTags,
    required this.selectedTags,
    required this.onTagToggle,
    required this.reviewCtrl,
    required this.onSubmit,
  });

  final int starRating;
  final ValueChanged<int> onStarTap;
  final List<String> highlightTags;
  final Set<String> selectedTags;
  final ValueChanged<String> onTagToggle;
  final TextEditingController reviewCtrl;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final faint = onSurface.withValues(alpha: 0.42);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Share your stay',
              style: GoogleFonts.fraunces(
                  fontStyle: FontStyle.italic,
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: onSurface)),
          const SizedBox(height: 6),
          Text(
            'Your honest review helps other travellers and rewards the host for great service.',
            style: GoogleFonts.inter(
                fontSize: 12.5, height: 1.55, color: onSurface.withValues(alpha: 0.6)),
          ),
          const SizedBox(height: 20),
          // Star picker
          _sectionLabel('Overall rating', faint),
          Row(
            children: List.generate(5, (i) {
              final filled = i < starRating;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => onStarTap(i),
                  child: GlassContainer(
                    width: 40,
                    height: 40,
                    borderRadius: BorderRadius.circular(12),
                    child: Center(
                      child: Icon(
                        filled ? Icons.star : Icons.star_border,
                        color: AppColors.accent,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 18),
          // Highlight tags
          _sectionLabel("What stood out?", faint),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: highlightTags.map((tag) {
              final selected = selectedTags.contains(tag);
              return GestureDetector(
                onTap: () => onTagToggle(tag),
                child: GlassContainer(
                  borderRadius: AppRadii.pillBorder,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 13, vertical: 8),
                  child: Text(
                    tag,
                    style: GoogleFonts.inter(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: selected ? AppColors.accent : onSurface,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          // Text area
          _sectionLabel('Your review', faint),
          GlassContainer(
            borderRadius: BorderRadius.circular(16),
            padding: const EdgeInsets.all(14),
            child: TextField(
              controller: reviewCtrl,
              maxLines: 4,
              maxLength: 500,
              style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: onSurface,
                  height: 1.55),
              decoration: InputDecoration(
                hintText:
                    'What was your experience like? The more detail the better…',
                hintStyle:
                    TextStyle(color: onSurface.withValues(alpha: 0.4)),
                border: InputBorder.none,
                isDense: true,
                counterStyle: GoogleFonts.inter(
                    fontSize: 9.5, color: faint),
              ),
            ),
          ),
          const SizedBox(height: 18),
          // Photo upload
          _sectionLabel('Add photos (optional)', faint),
          Row(
            children: [
              // Two filled thumbs
              ...List.generate(2, (i) {
                const colors = [
                  [Color(0xFF3A2E22), Color(0xFF1A140E)],
                  [Color(0xFF334A4A), Color(0xFF141D1D)],
                ];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: colors[i]),
                    ),
                  ),
                );
              }),
              // Add slot
              GlassContainer(
                width: 58,
                height: 58,
                borderRadius: BorderRadius.circular(12),
                child: Center(
                  child: Icon(Icons.add,
                      size: 18,
                      color: onSurface.withValues(alpha: 0.6)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Submit
          GoldPillButton(
            label: 'Submit Review',
            trailing: const Icon(Icons.arrow_forward, size: 14),
            onPressed: onSubmit,
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.06 * 11,
          color: color,
        ),
      ),
    );
  }
}

// ── Mock data types ───────────────────────────────────────────────────────

class _MockReview {
  final String initials;
  final String name;
  final String date;
  final int rating;
  final Color gradStart;
  final Color gradEnd;
  final String text;
  final int helpfulCount;
  final String? avatarPath;

  const _MockReview({
    required this.initials,
    required this.name,
    required this.date,
    required this.rating,
    required this.gradStart,
    required this.gradEnd,
    required this.text,
    required this.helpfulCount,
    this.avatarPath,
  });
}
