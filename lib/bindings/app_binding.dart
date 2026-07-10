import 'package:get/get.dart';
import '../controllers/splash_screen_controller.dart';
import '../controllers/theme_btn_controller.dart';
import '../controllers/theme_controller.dart';
import '../controllers/weather_controller.dart';
import '../controllers/weather_dialogbox_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashScreenController());
    Get.lazyPut(() => WeatherDialogboxController());
    Get.lazyPut(() => ThemeBtnController());
    Get.lazyPut(() => ThemeController());
    Get.lazyPut(() => WeatherController());
  }
}
