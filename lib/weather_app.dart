import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/utils/app_theme.dart';
import 'bindings/app_binding.dart';
import 'utils/app_routes.dart';
import 'utils/app_strings.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTittle,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      getPages: AppRoutes.routes,
      initialRoute: AppRoutes.splashScreen,
    );
  }
}
