import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weather_dialogbox_controller.dart';
import 'package:weather_app/utils/app_colors.dart';
import 'package:weather_app/utils/app_global.dart';
import 'package:weather_app/utils/app_strings.dart';
import '../controllers/theme_btn_controller.dart';
import '../controllers/theme_controller.dart';
import '../controllers/weather_controller.dart';
import 'widgets/textfileld.dart';
import 'widgets/theme_btn.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherDialogboxController dialogController =
      Get.find<WeatherDialogboxController>();
  final ThemeBtnController themeBtnController = Get.find<ThemeBtnController>();
  final WeatherController weatherController = Get.find<WeatherController>();
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const SizedBox(width: 10),
            // Text(
            //   AppStrings.appName,
            //   style: Get.textTheme.titleMedium!.copyWith(
            //     fontWeight: FontWeight.bold,
            //     fontSize: 24,
            //   ),
            // ),
            Text(
              AppStrings.appName,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            height: mq.height * 0.055,
            width: mq.width * 0.28,
            child: Stack(
              children: [
                // animated container.
                ThemeBtn(
                  themeBtnController: themeBtnController,
                  themeController: themeController,
                ),
                SizedBox(width: 15),
                // animated dot
                Obx(
                  () => AnimatedAlign(
                    alignment: themeBtnController.isDark.value
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    duration: const Duration(milliseconds: 300),
                    child: CircleAvatar(
                      backgroundColor: AppColors.grey,
                      radius: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: mq.width * 0.025),
        child: Column(
          children: [
            SizedBox(height: mq.height * 0.018),
            SearchField(
              textEditingController: weatherController.searchController,
            ),
            SizedBox(height: mq.height * 0.018),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              onPressed: () => weatherController.searchWeather(),
              child: Text(
                'Get Weather',
                style: TextStyle(color: AppColors.black, fontSize: 16),
              ),
            ),
            SizedBox(height: mq.height * 0.018),
            Obx(() {
              final state = weatherController.state.value;

              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.weather == null) {
                return const SizedBox();
              }

              final weatherInfo = [
                {
                  "title": "🌡 Temperature",
                  "values": [
                    "Current : ${state.weather!.main.temperature} °C",
                    "Feels Like : ${state.weather!.main.feelsLike} °C",
                    "Minimum : ${state.weather!.main.tempMin} °C",
                    "Maximum : ${state.weather!.main.tempMax} °C",
                  ],
                },
                {
                  "title": "🌬 Wind",
                  "values": [
                    "Speed : ${state.weather!.wind.speed} m/s",
                    "Gust : ${state.weather!.wind.gust} m/s",
                    "Direction : ${state.weather!.wind.deg}°",
                  ],
                },
                {
                  "title": "☁ Weather",
                  "values": [
                    "Condition : ${state.weather!.conditions.main}",
                    "Description : ${state.weather!.conditions.description}",
                  ],
                },
                {
                  "title": "💧 Atmosphere",
                  "values": [
                    "Humidity : ${state.weather!.main.humidity} %",
                    "Pressure : ${state.weather!.main.pressure} hPa",
                    "Sea Level : ${state.weather!.main.seaLevel} hPa",
                    "Ground Level : ${state.weather!.main.groundLevel} hPa",
                  ],
                },
              ];

              return Expanded(
                child: GridView.builder(
                  itemCount: weatherInfo.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    final item = weatherInfo[index];
                    final values = item["values"] as List<String>;

                    return Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.gradientLightMainColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            item["title"].toString(),
                            style: Get.textTheme.titleMedium!.copyWith(
                              color: AppColors.black,
                            ),
                          ),

                          const SizedBox(height: 10),

                          ...values.map(
                            (e) => Text(
                              e,
                              style: Get.textTheme.titleSmall!.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
