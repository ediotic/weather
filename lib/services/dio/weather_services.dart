import 'package:dio/dio.dart';
import '../../models/weather_model.dart';

class WeatherServices {
  final String baseUrl = "https://api.openweathermap.org/data/2.5";
  final String apiKey = "f7bf3ec86703e39554eebfaca0782d8f";

  final Dio dio = Dio();

  Future<WeatherModel?> getWeatherData(String cityName) async {
    try {
      String url = "$baseUrl/weather?q=$cityName&appid=$apiKey&units=metric";

      Response response = await dio.get(url);
      // on success
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      throw Exception(e.message ?? "something went wrong!");
     
      
    }
  }
}
