import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Adjust the import path if necessary

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a valid JSON response from OpenWeatherMap', () {
      // A realistic sample JSON response for Manila from the OpenWeatherMap API.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 30.25,
          "feels_like": 35.84,
          "temp_min": 29.82,
          "temp_max": 30.94,
          "pressure": 1009,
          "humidity": 68
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.09,
          "deg": 130
        },
        "clouds": {
          "all": 75
        },
        "dt": 1678816800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1678744747,
          "sunset": 1678788487
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Call the Weather.fromJson factory constructor
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert and expect values to match the JSON data
      expect(weather, isA<Weather>());
      // Use the 'city' property from your model
      expect(weather.city, 'Manila');
      expect(weather.temperature, 30.25);
      // Use the 'description' property from your model (which parses 'main' from the JSON)
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 68);
      expect(weather.windSpeed, 3.09);
    });

    test('should handle JSON with missing optional fields gracefully', () {
      // A sample JSON where some data might be missing.
      const String jsonString = '''
      {
        "weather": [],
        "main": {
          "temp": 25.0
        },
        "name": "Manila"
      }
      ''';

      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final weather = Weather.fromJson(jsonMap);

      // Expect default or null values for missing fields, and no errors.
      // Use the 'city' property from your model
      expect(weather.city, 'Manila');
      expect(weather.temperature, 25.0);
      // Your fromJson model will set this to 'Unknown' when the weather list is empty.
      expect(weather.description, 'Unknown');
      // Your fromJson model will set this to 0 when humidity is missing.
      expect(weather.humidity, 0);
      // Your fromJson model will set this to 0.0 when wind speed is missing.
      expect(weather.windSpeed, 0.0);
    });
  });
}
