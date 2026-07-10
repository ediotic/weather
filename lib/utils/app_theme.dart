import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {

  ///    LIGHT THEME
  static final lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightScafoldBgColor,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: AppColors.transparent,
      foregroundColor: AppColors.darkBlack,
    ),
        textTheme: TextTheme(
      // label
      labelSmall: TextStyle(color: AppColors.darkBlack , fontSize: 12 , fontWeight: FontWeight.w400),
      labelMedium: TextStyle(color: AppColors.darkBlack , fontSize: 18 , fontWeight: FontWeight.w500),
      labelLarge:  TextStyle(color: AppColors.darkBlack , fontSize: 22 , fontWeight: FontWeight.w600),

      // tittle
      titleSmall: TextStyle(color: AppColors.darkBlack , fontSize: 14 , fontWeight: FontWeight.w400),
      titleMedium: TextStyle(color: AppColors.darkBlack , fontSize: 20 , fontWeight: FontWeight.w500),
      titleLarge: TextStyle(color: AppColors.darkBlack , fontSize: 24 , fontWeight: FontWeight.w600),
      
    ),
  );


  ///    DARK THEME
  static final darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkScafoldBgColor,
     appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: AppColors.transparent,
      foregroundColor: AppColors.white,
    ),
    textTheme: TextTheme(
      // label
      labelSmall: TextStyle(color: AppColors.white , fontSize: 12 , fontWeight: FontWeight.w400),
      labelMedium: TextStyle(color: AppColors.white , fontSize: 18 , fontWeight: FontWeight.w500),
      labelLarge:  TextStyle(color: AppColors.white , fontSize: 22 , fontWeight: FontWeight.w600),

      // tittle
      titleSmall: TextStyle(color: AppColors.white , fontSize: 14 , fontWeight: FontWeight.w400),
      titleMedium: TextStyle(color: AppColors.white , fontSize: 20 , fontWeight: FontWeight.w500),
      titleLarge: TextStyle(color: AppColors.white , fontSize: 24 , fontWeight: FontWeight.w600),
      
    ),

  );
}