import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_colors.dart';
import '../utils/app_global.dart';
import '../utils/app_strings.dart';

class WeatherDialogboxController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkFirstTimeVisit();
  }

  Future<void> checkFirstTimeVisit() async {
    final pref = await SharedPreferences.getInstance();
    final bool isFirstTimeVisit = pref.getBool('isFirstTimeVisit') ?? true;

    if (isFirstTimeVisit) {
      await pref.setBool('isFirstTimeVisit', false);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getDialog();
      });
    }
  }

  void getDialog() => Get.dialog(
    AlertDialog(
      backgroundColor: AppColors.transparent,
      elevation: 1,
      contentPadding: EdgeInsets.zero,
      content: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: AppColors.mainBorderColor),
          borderRadius: BorderRadius.circular(20),
          gradient: AppColors.gradientLightMainColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud, size: 70, color: AppColors.grey),
            SizedBox(height: mq.height * 0.015),
            const Text(
              "मेघदूत में आपका स्वागत है",
              style: TextStyle(
                color: AppColors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: mq.height * 0.015),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainElevatedBtnclr,
              ),
              onPressed: () => Get.back(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    AppStrings.okay,
                    style: TextStyle(
                      color: AppColors.darkBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.thumb_up,
                    size: 26,
                    color: AppColors.lightScafoldBgColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
