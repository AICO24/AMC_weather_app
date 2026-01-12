import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/models/weather.dart'; // Adjust path if needed

void main() {
  group('Weather Model Test', () {
    test('should create a valid Weather object from Manila OpenWeatherMap JSON', () {
      // 1. Arrange: A realistic Manila sample response from OpenWeatherMap 2.5
      final Map<String, dynamic> manilaJson = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {"id": 803, "main": "Clouds", "description": "broken clouds", "icon": "04d"}
        ],
        "base": "stations",
        "main": {
          "temp": 31.5,
          "feels_like": 35.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1008,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": {"speed": 3.6, "deg": 240},
        "clouds": {"all": 75},
        "dt": 1705051200,
        "sys": {"type": 1, "id": 7905, "country": "PH", "sunrise": 1705011840, "sunset": 1705052400},
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(manilaJson);

      // 3. Assert: Verify the data matches the JSON
      // Note: Adjust the property names (cityName, temperature, etc.)
      // to match your actual model definitions in weather.dart
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 31.5);

      // If your model captures condition, verify it too:
      // expect(weather.condition, 'Clouds');
    });
  });
}
