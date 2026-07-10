import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  RxBool isDark = true.obs;

  // load theme

  Future<void> loadTheme() async {
    final pref = await SharedPreferences.getInstance();

    isDark.value = pref.getBool('isDark') ?? false;

    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
  }

  // toggle theme
  Future<void> toggleTheme() async {
    isDark.value = !isDark.value;
    // change theme
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
    // Theme save
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('isDark', isDark.value);
  }
}
