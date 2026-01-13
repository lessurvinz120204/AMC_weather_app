import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model - Manila JSON Test', () {

    test('should parse a valid Manila OpenWeatherMap response', () {
      // 1. Arrange: Real sample data for Manila
      const manilaJsonString = '''
      {
        "coord": { "lon": 120.9822, "lat": 14.6042 },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 31.5,
          "feels_like": 35.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1010,
          "humidity": 65
        },
        "visibility": 10000,
        "wind": { "speed": 4.12, "deg": 100 },
        "clouds": { "all": 75 },
        "dt": 1705132800,
        "sys": { "country": "PH" },
        "name": "Manila"
      }
      ''';

      final Map<String, dynamic> jsonMap = json.decode(manilaJsonString);

      // 2. Act: Call your fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Check if fields match the JSON above
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.description, 'broken clouds');
      expect(weather.humidity, 65);
      expect(weather.windSpeed, 4.12);
    });

    test('should fallback to default values when fields are missing', () {
      // Minimal JSON with missing fields
      final Map<String, dynamic> minimalJson = {
        "name": "Manila",
        "main": {
          "temp": 28.0
          // humidity missing
        },
        "weather": [
          {} // description missing
        ],
        "wind": {
          // speed missing
        }
      };

      final weather = Weather.fromJson(minimalJson);

      expect(weather.city, 'Manila');
      expect(weather.temperature, 28.0);
      expect(weather.description, 'Unknown'); // Default value from your model
      expect(weather.humidity, 0);            // Default value from your model
      expect(weather.windSpeed, 0.0);         // Default value from your model
    });
  });
}