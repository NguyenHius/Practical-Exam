class Place {
  const Place({
    required this.id,
    required this.name,
    required this.country,
    required this.imageUrl,
    required this.rating,
  });

  final int id;
  final String name;
  final String country;
  final String imageUrl;
  final double rating;

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? 'Unknown place',
      country: json['country'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
