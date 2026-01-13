class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json["name"] ?? 'Unknown',
      // Ensure we convert to double correctly
      temperature: (json['main']['temp'] ?? 0.0).toDouble(),
      description: json['weather'][0]['description'] ?? 'Unknown',
      // FIX: humidity is int, so use 0 instead of 0.0
      humidity: (json['main']['humidity'] ?? 0).toInt(),
      // FIX: added () after toDouble
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
    );
  }
}