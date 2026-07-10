import 'package:get/get.dart';
import 'package:weather_app/screens/weather_screen.dart';

import '../screens/splash_screen.dart';

class AppRoutes {
  // name of routes
  static const splashScreen = '/splashScreen';
  static const weatherScreen = '/weatherScreen';

  // list of routes
  static final List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: weatherScreen, page: () => WeatherScreen()),
  ];
}
