class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final String location;
  final double avgPrice;
  final double rating;
  final int reviewCount;
  final bool verified;

  const Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.location,
    required this.avgPrice,
    required this.rating,
    required this.reviewCount,
    this.verified = true,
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
  ),
  const Restaurant(
    id: 'habesha-2000',
    name: 'Habesha 2000',
    cuisine: 'Cultural',
    location: 'Addis Ababa',
    avgPrice: 220,
    rating: 4.6,
    reviewCount: 203,
  ),
  const Restaurant(
    id: 'lucy-restaurant',
    name: 'Lucy Restaurant',
    cuisine: 'Ethiopian',
    location: 'Lalibela',
    avgPrice: 250,
    rating: 4.8,
    reviewCount: 89,
  ),
];
