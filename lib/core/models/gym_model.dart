/// Model representing a partner gym.
class GymModel {
  final String name;
  final String location;
  final String price;
  final String details;
  final String rating;
  final String imageUrl;
  final String? mapImageUrl;

  const GymModel({
    required this.name,
    required this.location,
    required this.price,
    required this.details,
    required this.rating,
    required this.imageUrl,
    this.mapImageUrl,
  });

  /// Factory constructor to convert from legacy map format.
  factory GymModel.fromMap(Map<String, String> map) {
    return GymModel(
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      price: map['price'] ?? '',
      details: map['details'] ?? '',
      rating: map['rating'] ?? '',
      imageUrl: map['image'] ?? map['imageUrl'] ?? '',
      mapImageUrl: map['mapImageUrl'],
    );
  }

  /// Converts to legacy map format if needed.
  Map<String, String> toMap() {
    return {
      'name': name,
      'location': location,
      'price': price,
      'details': details,
      'rating': rating,
      'image': imageUrl,
      if (mapImageUrl != null) 'mapImageUrl': mapImageUrl!,
    };
  }
}
