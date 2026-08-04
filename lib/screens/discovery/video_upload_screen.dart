import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/theme.dart';
import '../../widgets/widgets.dart';
import '../../models/models.dart';

enum _UploadPanel { select, trim, publish }

/// Screen 14 — Video Upload Flow (`14-video-upload-flow.html`).
/// Three-panel flow: Select Source → Trim & Edit → Add Details / Publish.
class VideoUploadScreen extends ConsumerStatefulWidget {
  const VideoUploadScreen({super.key});

  @override
  ConsumerState<VideoUploadScreen> createState() => _VideoUploadScreenState();
}

class _VideoUploadScreenState extends ConsumerState<VideoUploadScreen> {
  _UploadPanel _panel = _UploadPanel.select;

  // Publish panel state
  final _captionCtrl = TextEditingController(
    text:
        'Sunrise from our rooftop — this is what ETB 3,200/night looks like in Lalibela 🌄 #Ethiopia #Lalibela',
  );
  _Privacy _privacy = _Privacy.public;
  bool _allowComments = true;
  bool _boostAd = false;

  // Interactive states
  int? _selectedDraft;
  String? _activeTool;
  double _playheadPosition = 0.0;
  String _taggedListing = 'Lucy Hotel Lalibela';

  @override
  void dispose() {
    _captionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Always-dark media chrome
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: AmbientGradientBackground(
        child: SafeArea(
          child: IndexedStack(
            index: _panel.index,
            children: [
              _SelectPanel(
                selectedDraft: _selectedDraft,
                onRecord: () => setState(() => _panel = _UploadPanel.trim),
                onUpload: () => setState(() => _panel = _UploadPanel.trim),
                onDraftSelected: (i) => setState(() {
                  _selectedDraft = i;
                  _panel = _UploadPanel.trim;
                }),
                onBack: () => context.pop(),
              ),
              _TrimPanel(
                activeTool: _activeTool,
                playheadPosition: _playheadPosition,
                onToolTap: (t) =>
                    setState(() => _activeTool = _activeTool == t ? null : t),
                onPlayheadChanged: (v) => setState(() => _playheadPosition = v),
                onBack: () => setState(() => _panel = _UploadPanel.select),
                onNext: () => setState(() => _panel = _UploadPanel.publish),
              ),
              _PublishPanel(
                captionCtrl: _captionCtrl,
                privacy: _privacy,
                allowComments: _allowComments,
                boostAd: _boostAd,
                taggedListing: _taggedListing,
                onBack: () => setState(() => _panel = _UploadPanel.trim),
                onPrivacyChanged: (p) => setState(() => _privacy = p),
                onAllowCommentsChanged: (v) =>
                    setState(() => _allowComments = v),
                onBoostAdChanged: (v) => setState(() => _boostAd = v),
                onListingTap: () => _showListingPicker(context),
                onSaveDraft: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Draft saved!')));
                  context.pop();
                },
                onPost: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Video posted!')),
                  );
                  context.pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showListingPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassContainer(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select a Listing',
                  style: GoogleFonts.fraunces(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.cream,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.cream,
                    size: 20,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  ...mockHotels.map(
                    (h) => ListTile(
                      leading: const Icon(
                        Icons.hotel,
                        color: AppColors.accent,
                        size: 20,
                      ),
                      title: Text(
                        h.name,
                        style: GoogleFonts.inter(
                          color: AppColors.cream,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        setState(() => _taggedListing = h.name);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  ...mockRestaurants.map(
                    (r) => ListTile(
                      leading: const Icon(
                        Icons.restaurant,
                        color: AppColors.accent,
                        size: 20,
                      ),
                      title: Text(
                        r.name,
                        style: GoogleFonts.inter(
                          color: AppColors.cream,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        setState(() => _taggedListing = r.name);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared top-row ─────────────────────────────────────────────────────────

class _TopRow extends StatelessWidget {
  const _TopRow({required this.title, required this.onBack, this.trailing});

  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GlassBackButton(onPressed: onBack),
          Text(
            title,
            style: GoogleFonts.fraunces(
              fontStyle: FontStyle.italic,
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: AppColors.cream,
            ),
          ),
          SizedBox(width: 38, child: trailing),
        ],
      ),
    );
  }
}

// ── Panel 1: Select source ────────────────────────────────────────────────

class _SelectPanel extends StatelessWidget {
  const _SelectPanel({
    required this.onRecord,
    required this.onUpload,
    required this.onBack,
    this.selectedDraft,
    required this.onDraftSelected,
  });

  final VoidCallback onRecord;
  final VoidCallback onUpload;
  final VoidCallback onBack;
  final int? selectedDraft;
  final ValueChanged<int> onDraftSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TopRow(title: 'New post', onBack: onBack),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SourceCard(
                  icon: Icons.videocam_outlined,
                  title: 'Record video',
                  subtitle: 'Use your camera, up to 3 minutes',
                  primary: true,
                  onTap: onRecord,
                ),
                const SizedBox(height: 14),
                _SourceCard(
                  icon: Icons.photo_library_outlined,
                  title: 'Upload from gallery',
                  subtitle: 'MP4 or MOV, max 500 MB',
                  onTap: onUpload,
                ),
              ],
            ),
          ),
        ),
        // Draft strip
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CONTINUE A DRAFT',
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.05 * 10.5,
                  color: AppColors.cream.withValues(alpha: 0.42),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 72,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, i) => _DraftThumb(
                    index: i,
                    selected: selectedDraft == i,
                    onTap: () => onDraftSelected(i),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: BorderRadius.circular(AppRadii.cardLg),
      padding: const EdgeInsets.all(22),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, size: 26, color: AppColors.accent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.cream,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 11.5,
                    color: AppColors.cream.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DraftThumb extends StatelessWidget {
  const _DraftThumb({
    required this.index,
    this.selected = false,
    required this.onTap,
  });
  final int index;
  final bool selected;
  final VoidCallback onTap;

  static const _colors = [
    [Color(0xFF4A3320), Color(0xFF2A1D12)],
    [Color(0xFF3A3F2E), Color(0xFF1A1D14)],
    [Color(0xFF334A4A), Color(0xFF141D1D)],
  ];

  static const _labels = ['0:42', '1:10', '0:28'];

  @override
  Widget build(BuildContext context) {
    final colors = _colors[index % _colors.length];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 54,
        height: 72,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: selected
              ? Border.all(color: AppColors.accent, width: 2)
              : null,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Text(
              _labels[index % _labels.length],
              style: GoogleFonts.inter(
                fontSize: 7,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Panel 2: Trim & edit ──────────────────────────────────────────────────

class _TrimPanel extends StatelessWidget {
  const _TrimPanel({
    required this.onBack,
    required this.onNext,
    this.activeTool,
    required this.playheadPosition,
    required this.onToolTap,
    required this.onPlayheadChanged,
  });
  final VoidCallback onBack;
  final VoidCallback onNext;
  final String? activeTool;
  final double playheadPosition;
  final ValueChanged<String> onToolTap;
  final ValueChanged<double> onPlayheadChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TopRow(
          title: 'Trim & edit',
          onBack: onBack,
          trailing: GestureDetector(
            onTap: onNext,
            child: Text(
              'Next',
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.accent,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Preview box
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: GlassContainer(
              borderRadius: BorderRadius.circular(AppRadii.cardLg),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Placeholder gradient
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.cardLg),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF3A2E22), Color(0xFF14101A)],
                        ),
                      ),
                    ),
                  ),
                  // Timestamp badge
                  Positioned(
                    top: 14,
                    left: 14,
                    child: GlassContainer(
                      borderRadius: AppRadii.pillBorder,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: Text(
                        '${(playheadPosition * 42).toStringAsFixed(0)}:00 / 0:42',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AppColors.cream,
                        ),
                      ),
                    ),
                  ),
                  // Play button
                  Center(
                    child: GlassContainer(
                      width: 56,
                      height: 56,
                      borderRadius: BorderRadius.circular(AppRadii.avatar),
                      child: const Center(
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: AppColors.cream,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Trim strip
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0:00',
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.cream.withValues(alpha: 0.42),
                    ),
                  ),
                  Text(
                    'Drag to trim',
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      color: AppColors.cream.withValues(alpha: 0.42),
                    ),
                  ),
                  Text(
                    '0:42',
                    style: GoogleFonts.inter(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.cream.withValues(alpha: 0.42),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onHorizontalDragUpdate: (details) {
                  final newPos =
                      playheadPosition + (details.primaryDelta! / 300);
                  onPlayheadChanged(newPos.clamp(0.0, 1.0));
                },
                onTapDown: (details) {
                  final newPos = details.localPosition.dx / 300;
                  onPlayheadChanged(newPos.clamp(0.0, 1.0));
                },
                child: SizedBox(
                  height: 46,
                  width: 300,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Row(
                          children: List.generate(6, (i) {
                            const grads = [
                              [Color(0xFF4A3320), Color(0xFF2A1D12)],
                              [Color(0xFF3A3F2E), Color(0xFF1A1D14)],
                              [Color(0xFF334A4A), Color(0xFF141D1D)],
                            ];
                            final g = grads[i % grads.length];
                            return Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: g,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      Positioned(
                        left: playheadPosition * 290,
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: 4,
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(2),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accent.withValues(alpha: 0.5),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        // Tool chips
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              _ToolChip(
                icon: Icons.tune,
                label: 'Filters',
                selected: activeTool == 'Filters',
                onTap: () => onToolTap('Filters'),
              ),
              const SizedBox(width: 10),
              _ToolChip(
                icon: Icons.music_note_outlined,
                label: 'Music',
                selected: activeTool == 'Music',
                onTap: () => onToolTap('Music'),
              ),
              const SizedBox(width: 10),
              _ToolChip(
                icon: Icons.text_fields_outlined,
                label: 'Text',
                selected: activeTool == 'Text',
                onTap: () => onToolTap('Text'),
              ),
              const SizedBox(width: 10),
              _ToolChip(
                icon: Icons.crop_outlined,
                label: 'Crop',
                selected: activeTool == 'Crop',
                onTap: () => onToolTap('Crop'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
      ],
    );
  }
}

class _ToolChip extends StatelessWidget {
  const _ToolChip({
    required this.icon,
    required this.label,
    this.selected = false,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: selected
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accent, width: 1.5),
                )
              : null,
          child: GlassContainer(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            borderRadius: BorderRadius.circular(16),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 17,
                  color: selected ? AppColors.accent : AppColors.cream,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.accent : AppColors.cream,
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

// ── Panel 3: Caption / publish ────────────────────────────────────────────

enum _Privacy { public, followers, onlyMe }

class _PublishPanel extends StatelessWidget {
  const _PublishPanel({
    required this.captionCtrl,
    required this.privacy,
    required this.allowComments,
    required this.boostAd,
    required this.taggedListing,
    required this.onBack,
    required this.onPrivacyChanged,
    required this.onAllowCommentsChanged,
    required this.onBoostAdChanged,
    required this.onListingTap,
    required this.onSaveDraft,
    required this.onPost,
  });

  final TextEditingController captionCtrl;
  final _Privacy privacy;
  final bool allowComments;
  final bool boostAd;
  final String taggedListing;
  final VoidCallback onBack;
  final ValueChanged<_Privacy> onPrivacyChanged;
  final ValueChanged<bool> onAllowCommentsChanged;
  final ValueChanged<bool> onBoostAdChanged;
  final VoidCallback onListingTap;
  final VoidCallback onSaveDraft;
  final VoidCallback onPost;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TopRow(title: 'Add details', onBack: onBack),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail + caption
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Thumbnail
                    Stack(
                      children: [
                        Container(
                          width: 66,
                          height: 88,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF4A3320), Color(0xFF2A1D12)],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: GlassContainer(
                            width: 18,
                            height: 18,
                            borderRadius: BorderRadius.circular(
                              AppRadii.avatar,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.edit_outlined,
                                size: 9,
                                color: AppColors.cream,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    // Caption
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 88,
                            child: TextField(
                              controller: captionCtrl,
                              maxLines: null,
                              expands: true,
                              style: GoogleFonts.inter(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.cream,
                                height: 1.5,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Write a caption…',
                                hintStyle: TextStyle(
                                  color: AppColors.cream.withValues(alpha: 0.4),
                                ),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              '${captionCtrl.text.length} / 300',
                              style: GoogleFonts.inter(
                                fontSize: 9.5,
                                color: AppColors.cream.withValues(alpha: 0.42),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Tag a listing
                _fieldLabel('Tag a listing'),
                GestureDetector(
                  onTap: onListingTap,
                  child: GlassContainer(
                    borderRadius: BorderRadius.circular(14),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.cream,
                          shadows: [],
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.16),
                            borderRadius: AppRadii.pillBorder,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.photo_camera_outlined,
                                size: 11,
                                color: AppColors.accent,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                taggedListing,
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Privacy
                _fieldLabel('Who can watch this'),
                Row(
                  children: [
                    _PrivacyChip(
                      label: 'Public',
                      value: _Privacy.public,
                      current: privacy,
                      onTap: onPrivacyChanged,
                    ),
                    const SizedBox(width: 8),
                    _PrivacyChip(
                      label: 'Followers',
                      value: _Privacy.followers,
                      current: privacy,
                      onTap: onPrivacyChanged,
                    ),
                    const SizedBox(width: 8),
                    _PrivacyChip(
                      label: 'Only me',
                      value: _Privacy.onlyMe,
                      current: privacy,
                      onTap: onPrivacyChanged,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Toggles
                _ToggleRow(
                  title: 'Allow comments',
                  value: allowComments,
                  onChanged: onAllowCommentsChanged,
                ),
                const SizedBox(height: 10),
                _ToggleRow(
                  title: 'Boost with an ad',
                  subtitle: 'Set up after posting',
                  value: boostAd,
                  onChanged: onBoostAdChanged,
                ),
                const SizedBox(height: 20),
                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: GlassContainer(
                        borderRadius: AppRadii.pillBorder,
                        onTap: onSaveDraft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Text(
                            'Save Draft',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.cream,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: GoldPillButton(
                        label: 'Post Video',
                        trailing: const Icon(Icons.arrow_forward, size: 14),
                        onPressed: onPost,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.05 * 10.5,
          color: AppColors.cream.withValues(alpha: 0.42),
        ),
      ),
    );
  }
}

class _PrivacyChip extends StatelessWidget {
  const _PrivacyChip({
    required this.label,
    required this.value,
    required this.current,
    required this.onTap,
  });
  final String label;
  final _Privacy value;
  final _Privacy current;
  final ValueChanged<_Privacy> onTap;

  @override
  Widget build(BuildContext context) {
    final selected = value == current;
    return Expanded(
      child: GlassContainer(
        borderRadius: BorderRadius.circular(14),
        onTap: () => onTap(value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: selected
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.accent, width: 1.5),
                )
              : null,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.cream,
            ),
          ),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: BorderRadius.circular(14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: AppColors.cream.withValues(alpha: 0.6),
                    ),
                  ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.accent,
            activeTrackColor: AppColors.accent.withValues(alpha: 0.35),
            inactiveTrackColor: Colors.white.withValues(alpha: 0.15),
            inactiveThumbColor: AppColors.cream,
          ),
        ],
      ),
    );
  }
}
