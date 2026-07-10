import 'main_weather_data_mode.dart';
import 'weather_condition_model.dart';
import 'wind_model.dart';

class WeatherModel {
  final String cityName;
  final String countryName;
  final WeatherCondition conditions;
  final Wind wind;
  final MainWeatherData main;

  WeatherModel({
    required this.cityName,
    required this.countryName,
    required this.conditions,
    required this.wind,
    required this.main,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      countryName: json['sys']['country'],
      conditions: WeatherCondition.fromJson(json['weather'][0]),
      wind: Wind.fromJson(json['wind']),
      main: MainWeatherData.fromJson(json['main']),
    );
  }
}
