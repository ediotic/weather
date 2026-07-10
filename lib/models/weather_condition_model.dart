class WeatherCondition {
  final String main;
  final String description;

  WeatherCondition({required this.main, required this.description});
  factory WeatherCondition.fromJson(Map<String, dynamic> json) {
    return WeatherCondition(
      main: json['main'],
      description: json['description'],
    );
  }
}
