import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/utils/app_colors.dart';
import '../services/dio/weather_services.dart';
import '../services/weather_state.dart';

class WeatherController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final WeatherServices weatherServices = WeatherServices();

  final state = WeatherState(
    isLoading: false,
    errorMsg: "",
    weather: null,
  ).obs;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> searchWeather() async {
    // Validation
    if (searchController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter a city name",
        backgroundGradient: AppColors.errorSnackbarGradient,
        colorText: AppColors.black,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    try {
      // Loading Start
      state.value = state.value.copyWith(
        isLoading: true,
        errorMsg: "",
      );

      // API Call
      final weather = await weatherServices.getWeatherData(
        searchController.text.trim(),
      );

      // Success
      state.value = state.value.copyWith(
        isLoading: false,
        weather: weather,
        errorMsg: "",
      );
    } catch (e) {
      // Error
      state.value = state.value.copyWith(
        isLoading: false,
        errorMsg: e.toString(),
      );

      Get.snackbar(
        "Weather Error",
        e.toString(),
        backgroundGradient: AppColors.errorSnackbarGradient,
        colorText: AppColors.black,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}