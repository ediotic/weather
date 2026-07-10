import 'package:flutter/material.dart';

class AppColors {
  // scafolod bg colors
  static const lightScafoldBgColor = Color.fromARGB(255, 175, 247, 225);
  static const darkScafoldBgColor = Color(0xFF121212);

  // colors
  static const darkBlack = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const transparent = Colors.transparent;
  static const black = Color(0xFF1E293B);
  static const grey = Color(0xFF64748B);

  // elevated btn colors
  static const mainElevatedBtnclr = Color.fromARGB(255, 13, 119, 96);

  //border colors
  static const mainBorderColor = Color.fromARGB(255, 37, 184, 152);

  // gradients
  static const gradientLightMainColor = LinearGradient(
    colors: [
      Color.fromARGB(255, 163, 244, 226),
      Color.fromARGB(255, 36, 171, 142),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const errorSnackbarGradient = LinearGradient(
    colors: [
      Color.fromARGB(255, 245, 166, 166),
      Color.fromARGB(255, 234, 47, 19),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const textFieldBoxGradient = LinearGradient(colors: [
      Color.fromARGB(255, 237, 242, 242),
      Color.fromARGB(255, 178, 184, 183),
  ], begin: Alignment.topLeft,
    end: Alignment.bottomRight,);
}
