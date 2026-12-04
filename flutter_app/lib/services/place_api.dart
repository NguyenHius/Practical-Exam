import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/place.dart';

class PlaceApi {
  PlaceApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _defaultBaseUrl = 'http://10.0.2.2:8080';

  String get _baseUrl {
    const configuredUrl = String.fromEnvironment('API_BASE_URL');
    return configuredUrl.isEmpty ? _defaultBaseUrl : configuredUrl;
  }

  /// Retrieves every destination from the backend.
  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse('$_baseUrl/api/places');

    try {
      final response = await _client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw PlaceApiException(
          'Server returned HTTP ${response.statusCode}.',
        );
      }

      final decodedBody = jsonDecode(response.body);
      if (decodedBody is! List) {
        throw const PlaceApiException(
          'Invalid API response: expected a JSON array.',
        );
      }

      return decodedBody
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const PlaceApiException(
                'Invalid place item in API response.',
              );
            }
            return Place.fromJson(item);
          })
          .toList(growable: false);
    } on PlaceApiException {
      rethrow;
    } on FormatException {
      throw const PlaceApiException('The server returned invalid JSON.');
    } catch (error) {
      throw PlaceApiException('Could not load destinations: $error');
    }
  }

  void dispose() {
    _client.close();
  }
}

class PlaceApiException implements Exception {
  const PlaceApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
