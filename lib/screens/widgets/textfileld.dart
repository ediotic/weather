import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/weather_controller.dart';
import '../../utils/app_colors.dart';

class SearchField extends StatelessWidget {
  final TextEditingController textEditingController;
  const SearchField({super.key, required this.textEditingController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.textFieldBoxGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.black,
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        textInputAction: TextInputAction.search,
        onSubmitted: (_) {
          Get.find<WeatherController>().searchWeather();
        },
        controller: textEditingController,
        style: TextStyle(color: AppColors.black),
        decoration: InputDecoration(
          hintText: 'search cities weather',
          prefixIcon: Icon(Icons.search, color: AppColors.darkBlack),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
