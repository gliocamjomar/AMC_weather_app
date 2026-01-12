import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Ensure this path matches your project structure
import 'package:weather/models/weather.dart';

void main() {
  group('Weather Model - Manila Sample', () {
    test('should return a valid Weather model from OpenWeatherMap JSON', () {
      // 1. Arrange: A realistic Manila Sample from OpenWeatherMap API
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 31.2,
          "humidity": 65
        },
        "wind": {"speed": 4.12},
        "name": "Manila",
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: FIXED to match your Weather class fields
      expect(weather.city, 'Manila');            // Changed from cityName
      expect(weather.temperature, 31.2);
      expect(weather.description, 'broken clouds'); // Changed from mainCondition
      expect(weather.humidity, 65);
      expect(weather.windSpeed, 4.12);
    });

    test('should handle temperature as an integer if API returns it without decimals', () {
      final Map<String, dynamic> jsonWithInt = {
        "name": "Manila",
        "main": {"temp": 31, "humidity": 60},
        "weather": [{"description": "clear sky"}],
        "wind": {"speed": 5.0}
      };

      final weather = Weather.fromJson(jsonWithInt);
      // This tests if our .toDouble() logic in the model works
      expect(weather.temperature, 31.0);
    });
  });
}
