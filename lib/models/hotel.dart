class Room {
  final String name;
  final double pricePerNight;
  final int roomsAvailable;
  final int sleeps;
  final String? imagePath;

  const Room({
    required this.name,
    required this.pricePerNight,
    required this.roomsAvailable,
    required this.sleeps,
    this.imagePath,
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
  final String? coverPath;
  final List<String> galleryUrls;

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
    this.coverPath,
    this.galleryUrls = const [],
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
      Room(name: 'Standard Room', pricePerNight: 3200, roomsAvailable: 6, sleeps: 2, imagePath: 'assets/images/rooms/standard_room.jpg'),
      Room(name: 'Deluxe Rooftop Suite', pricePerNight: 5600, roomsAvailable: 3, sleeps: 2, imagePath: 'assets/images/rooms/deluxe_suite.jpg'),
    ],
    description:
        'A boutique hotel steps from the rock-hewn churches, with rooftop views over the escarpment and traditional Ethiopian breakfast included.',
    coverPath: 'assets/images/hotels/lucy_cover.jpg',
    galleryUrls: const [
      'assets/images/hotels/lucy_gal1.jpg',
      'assets/images/hotels/lucy_gal2.jpg',
      'assets/images/hotels/lucy_gal3.jpg',
      'assets/images/hotels/lucy_gal4.jpg',
      'assets/images/hotels/lucy_gal5.jpg',
      'assets/images/hotels/lucy_gal6.jpg',
    ],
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
    coverPath: 'assets/images/hotels/tigist_cover.jpg',
    galleryUrls: const [
      'assets/images/hotels/tigist_gal1.jpg',
      'assets/images/hotels/tigist_gal2.jpg',
      'assets/images/hotels/tigist_gal3.jpg',
      'assets/images/hotels/tigist_gal4.jpg',
      'assets/images/hotels/tigist_gal5.jpg',
      'assets/images/hotels/tigist_gal6.jpg',
    ],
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
    coverPath: 'assets/images/hotels/roha_cover.jpg',
    galleryUrls: const [
      'assets/images/hotels/roha_gal1.jpg',
      'assets/images/hotels/roha_gal2.jpg',
      'assets/images/hotels/roha_gal3.jpg',
      'assets/images/hotels/roha_gal4.jpg',
      'assets/images/hotels/roha_gal5.jpg',
      'assets/images/hotels/roha_gal6.jpg',
    ],
  ),
];
