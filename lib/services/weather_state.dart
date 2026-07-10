import '../models/weather_model.dart';

class WeatherState {
  final bool isLoading;
  final String errorMsg;
  final WeatherModel? weather;

  WeatherState({
    required this.isLoading,
    required this.errorMsg,
    required this.weather,
  });


   // taki bar bar chiz na krni pde 
  WeatherState copyWith({
    bool? isLoading,
    String? errorMsg,
    WeatherModel? weather,
  }) {
    return WeatherState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg ?? this.errorMsg,
      weather: weather ?? this.weather,
    );
  }
}