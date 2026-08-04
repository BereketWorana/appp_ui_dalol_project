class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final String location;
  final double avgPrice;
  final double rating;
  final int reviewCount;
  final bool verified;
  final String? coverPath;
  final List<String> galleryUrls;

  const Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.location,
    required this.avgPrice,
    required this.rating,
    required this.reviewCount,
    this.verified = true,
    this.coverPath,
    this.galleryUrls = const [],
  });
}

final List<Restaurant> mockRestaurants = [
  const Restaurant(
    id: 'ben-abeba',
    name: 'Ben Abeba',
    cuisine: 'Ethiopian',
    location: 'Lalibela',
    avgPrice: 180,
    rating: 4.7,
    reviewCount: 156,
    coverPath: 'assets/images/restaurants/ben_abeba.jpg',
    galleryUrls: [
      'assets/images/restaurants/ben_abeba_gal1.jpg',
      'assets/images/restaurants/ben_abeba_gal2.jpg',
      'assets/images/restaurants/ben_abeba_gal3.jpg',
      'assets/images/restaurants/ben_abeba_gal4.jpg',
    ],
  ),
  const Restaurant(
    id: 'habesha-2000',
    name: 'Habesha 2000',
    cuisine: 'Cultural',
    location: 'Addis Ababa',
    avgPrice: 220,
    rating: 4.6,
    reviewCount: 203,
    coverPath: 'assets/images/restaurants/habesha_2000.jpg',
    galleryUrls: [
      'assets/images/restaurants/habesha_2000_gal1.jpg',
      'assets/images/restaurants/habesha_2000_gal2.jpg',
      'assets/images/restaurants/habesha_2000_gal3.jpg',
      'assets/images/restaurants/habesha_2000_gal4.jpg',
    ],
  ),
  const Restaurant(
    id: 'lucy-restaurant',
    name: 'Lucy Restaurant',
    cuisine: 'Ethiopian',
    location: 'Lalibela',
    avgPrice: 250,
    rating: 4.8,
    reviewCount: 89,
    coverPath: 'assets/images/restaurants/lucy_restaurant.jpg',
    galleryUrls: [
      'assets/images/restaurants/lucy_restaurant_gal1.jpg',
      'assets/images/restaurants/lucy_restaurant_gal2.jpg',
      'assets/images/restaurants/lucy_restaurant_gal3.jpg',
      'assets/images/restaurants/lucy_restaurant_gal4.jpg',
    ],
  ),
];
