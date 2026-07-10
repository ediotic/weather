class MainWeatherData {
  final double temperature;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final int pressure;
  final int humidity;
  final int seaLevel;
  final int groundLevel;

  MainWeatherData({
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
    required this.seaLevel,
    required this.groundLevel,
    required this.feelsLike,
  });
  factory MainWeatherData.fromJson(Map<String, dynamic> json) {
    return MainWeatherData(
      temperature: (json['temp'] as num).toDouble(),
      tempMin: (json['temp_min'] as num).toDouble(),
      tempMax: (json['temp_max'] as num).toDouble(),
      pressure: json['pressure'] ?? 0,
      humidity: json['humidity'] ?? 0,
      seaLevel: json['sea_level'] ?? 0,
      groundLevel: json['grnd_level'] ?? 0,
      feelsLike: (json['feels_like'] as num).toDouble(),
    );
  }
}
