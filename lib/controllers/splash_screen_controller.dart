import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import '../utils/app_global.dart';
import '../utils/app_routes.dart';

class SplashScreenController extends GetxController {
  RxDouble logoWidth = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    checkFirstTime();
    logoSize();
  }

  Future<void> checkFirstTime() async {
    final pref = await SharedPreferences.getInstance();
    final bool isFirstTime = pref.getBool('isFirstTime') ?? true;
    if (isFirstTime) {
    } else {
      await Future.delayed(const Duration(seconds: 2), () {
        /// Todo shared pref
        Get.offAllNamed(AppRoutes.weatherScreen);
      });
    }
    pref.setBool('isFirstTime', false);
  }

  void logoSize() {
    // initial logo size
    logoWidth.value = mq.width * 0.8;

    // after shrink
    Future.delayed(
      const Duration(seconds: 1),
      () => logoWidth.value = mq.width * 0.3,
    );
  }
}
