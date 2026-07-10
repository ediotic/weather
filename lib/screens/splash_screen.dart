import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_screen_controller.dart';
import '../utils/app_global.dart';
import '../utils/app_logos.dart';
import '../utils/app_strings.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.sizeOf(context);
    final SplashScreenController controller =
        Get.find<SplashScreenController>();
    return Scaffold(
      body: Obx(
        () => Center(
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
            width: controller.logoWidth.value,
            height: controller.logoWidth.value * 0.5,
            child: Image.asset(AppLogos.mainAppLogo, fit: BoxFit.contain),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: mq.height * 0.018),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.appName,
              style: Get.textTheme.labelLarge,
            ),
            SizedBox(child: const Icon(Icons.thunderstorm)),
          ],
        ),
      ),
    );
  }
}
