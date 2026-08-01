class Room {
  final String name;
  final double pricePerNight;
  final int roomsAvailable;
  final int sleeps;

  const Room({
    required this.name,
    required this.pricePerNight,
    required this.roomsAvailable,
    required this.sleeps,
  });
}

class Hotel {
  final String id;
  final String name;
  final String location;
  final String address;
  final double pricePerNight;
  final double rating;
  final int reviewCount;
  final bool verified;
  final bool freeCancellation;
  final List<String> amenities;
  final List<Room> rooms;
  final String description;

  const Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.pricePerNight,
    required this.rating,
    required this.reviewCount,
    this.verified = true,
    this.freeCancellation = true,
    this.amenities = const [],
    this.rooms = const [],
    this.description = '',
  });
}

final List<Hotel> mockHotels = [
  Hotel(
    id: 'lucy-hotel-lalibela',
    name: 'Lucy Hotel Lalibela',
    location: 'Lalibela',
    address: 'Sq. Kidus Giyorgis Rd, Lalibela',
    pricePerNight: 3200,
    rating: 4.8,
    reviewCount: 241,
    amenities: const [
      'Free WiFi',
      'Parking',
      'Breakfast included',
      'Pool',
      'Air conditioning',
      'Pet friendly',
    ],
    rooms: const [
      Room(name: 'Standard Room', pricePerNight: 3200, roomsAvailable: 6, sleeps: 2),
      Room(name: 'Deluxe Rooftop Suite', pricePerNight: 5600, roomsAvailable: 3, sleeps: 2),
    ],
    description:
        'A boutique hotel steps from the rock-hewn churches, with rooftop views over the escarpment and traditional Ethiopian breakfast included.',
  ),
  Hotel(
    id: 'tigist-guesthouse',
    name: 'Tigist Guesthouse',
    location: 'Lalibela',
    address: '600 m from town center',
    pricePerNight: 1850,
    rating: 4.5,
    reviewCount: 98,
    amenities: const ['Free WiFi', 'Parking'],
  ),
  Hotel(
    id: 'roha-cliff-resort',
    name: 'Roha Cliff Resort',
    location: 'Lalibela',
    address: '3.4 km · shuttle available',
    pricePerNight: 5600,
    rating: 4.9,
    reviewCount: 312,
    amenities: const ['Pool', 'Breakfast included', 'Air conditioning'],
  ),
];
