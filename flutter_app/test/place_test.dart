import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel_app/models/place.dart';

void main() {
  test('Place.fromJson parses API destination data', () {
    final place = Place.fromJson({
      'id': 1,
      'name': 'Ha Noi',
      'country': 'Vietnam',
      'imageUrl': 'https://example.com/hanoi.jpg',
      'rating': 4.8,
    });

    expect(place.id, 1);
    expect(place.name, 'Ha Noi');
    expect(place.country, 'Vietnam');
    expect(place.rating, 4.8);
  });
}
