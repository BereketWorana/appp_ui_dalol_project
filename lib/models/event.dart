class EventTicketTier {
  final String id;
  final String name;
  final double price;
  final String description;
  final int remaining;

  const EventTicketTier({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.remaining,
  });
}

class HospitalityEvent {
  final String id;
  final String name;
  final String location;
  final String month;
  final int day;
  final String timeLabel;
  final String priceLabel;
  final double? priceFrom;
  final bool featured;
  final String category;
  final String description;
  final List<EventTicketTier> tiers;
  final String? coverPath;

  const HospitalityEvent({
    required this.id,
    required this.name,
    required this.location,
    required this.month,
    required this.day,
    required this.timeLabel,
    required this.priceLabel,
    this.priceFrom,
    this.featured = false,
    this.category = 'Culture',
    this.description = '',
    this.tiers = const [],
    this.coverPath,
  });
}

final List<HospitalityEvent> mockEvents = [
  HospitalityEvent(
    id: 'lalibela-rock-church-tour',
    name: 'Lalibela Rock Church Tour',
    location: 'Lalibela',
    month: 'SEP',
    day: 14,
    timeLabel: '8:00 AM',
    priceLabel: 'ETB 450',
    priceFrom: 450,
    category: 'Culture',
    featured: true,
    coverPath: 'assets/images/events/rock_church_tour.jpg',
    description:
        'Guided morning tour of the UNESCO rock-hewn churches with a local historian and traditional coffee ceremony.',
    tiers: const [
      EventTicketTier(
        id: 'general',
        name: 'General admission',
        price: 450,
        description: 'Includes guide and coffee ceremony',
        remaining: 42,
      ),
      EventTicketTier(
        id: 'vip',
        name: 'VIP with transport',
        price: 850,
        description: 'Hotel pickup + reserved seating',
        remaining: 12,
      ),
    ],
  ),
  const HospitalityEvent(
    id: 'timkat-eve',
    name: 'Timkat Eve Celebration',
    location: 'Gonder',
    month: 'SEP',
    day: 19,
    timeLabel: '6:00 PM',
    priceLabel: 'Free',
    category: 'Culture',
    coverPath: 'assets/images/events/timkat_eve.jpg',
  ),
  HospitalityEvent(
    id: 'simien-mountains-trek',
    name: 'Simien Mountains Trek',
    location: 'Simien',
    month: 'SEP',
    day: 22,
    timeLabel: '2 days',
    priceLabel: 'ETB 2,800',
    priceFrom: 2800,
    category: 'Tours',
    coverPath: 'assets/images/events/simien_trek.jpg',
    description: 'Two-day guided trek with park fees, meals, and camping gear included.',
    tiers: const [
      EventTicketTier(
        id: 'standard',
        name: 'Standard trek',
        price: 2800,
        description: 'Shared guide, group camping',
        remaining: 18,
      ),
    ],
  ),
  const HospitalityEvent(
    id: 'addis-jazz-night',
    name: 'Addis Jazz Night',
    location: 'Addis Ababa',
    month: 'OCT',
    day: 5,
    timeLabel: '8:30 PM',
    priceLabel: 'ETB 350',
    priceFrom: 350,
    category: 'Music',
    coverPath: 'assets/images/events/addis_jazz.jpg',
  ),
];
