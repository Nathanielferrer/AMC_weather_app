class Weather {
  //properties (field that hold our weather data)
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  // Constructor : initializes all field
  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'] ?? 'Unknown',
      temperature: (json['main']?['temp'] as num?)?.toDouble() ?? 0.0,
      description: (json['weather'] as List?)?.isNotEmpty == true
          ? json['weather'][0]['main'] ?? 'Unknown'
          : 'Unknown',
      humidity: (json['main']?['humidity'] as num?)?.toInt() ?? 0,
      windSpeed: (json['wind']?['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
