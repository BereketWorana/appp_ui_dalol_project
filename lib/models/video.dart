enum VideoCtaType { bookHotel, viewMenu, getTickets }

class VideoItem {
  final String id;
  final String creatorHandle;
  final String creatorInitials;
  final bool verified;
  final String caption;
  final String location;
  final int likes;
  final int comments;
  final VideoCtaType ctaType;
  final String ctaLabel;
  final String? linkedEntityId;

  const VideoItem({
    required this.id,
    required this.creatorHandle,
    required this.creatorInitials,
    required this.caption,
    required this.location,
    required this.likes,
    required this.comments,
    required this.ctaType,
    required this.ctaLabel,
    this.linkedEntityId,
    this.verified = true,
  });
}

final List<VideoItem> mockVideos = [
  const VideoItem(
    id: 'v1',
    creatorHandle: '@lucyhotel.lalibela',
    creatorInitials: 'LH',
    caption: 'Sunrise from our rooftop — this is what ETB 3,200/night looks like in Lalibela',
    location: 'Lucy Hotel Lalibela · Tap to view listing',
    likes: 3204,
    comments: 148,
    ctaType: VideoCtaType.bookHotel,
    ctaLabel: 'Book Now',
    linkedEntityId: 'lucy-hotel-lalibela',
  ),
  const VideoItem(
    id: 'v2',
    creatorHandle: '@lalibela.guide',
    creatorInitials: 'LG',
    caption: 'Rock churches at golden hour never get old #Ethiopia #Lalibela',
    location: 'Lalibela Rock Churches · Tap to view tour',
    likes: 1892,
    comments: 76,
    verified: false,
    ctaType: VideoCtaType.getTickets,
    ctaLabel: 'Get Tickets',
    linkedEntityId: 'lalibela-rock-church-tour',
  ),
  const VideoItem(
    id: 'v3',
    creatorHandle: '@benabeba',
    creatorInitials: 'BA',
    caption: 'Injera lunch spread at Ben Abeba — views over the escarpment included',
    location: 'Ben Abeba · Lalibela',
    likes: 2410,
    comments: 92,
    ctaType: VideoCtaType.viewMenu,
    ctaLabel: 'View Menu',
    linkedEntityId: 'ben-abeba',
  ),
];
