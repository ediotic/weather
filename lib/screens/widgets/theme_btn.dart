import 'package:flutter/material.dart';

import '../../controllers/theme_btn_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../utils/app_colors.dart';

class ThemeBtn extends StatelessWidget {
  const ThemeBtn({
    super.key,
    required this.themeBtnController,
    required this.themeController,
  });

  final ThemeBtnController themeBtnController;
  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      decoration: BoxDecoration(
        gradient: AppColors.gradientLightMainColor,
        borderRadius: BorderRadius.circular(40),
      ),
      duration: const Duration(milliseconds: 500),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              themeBtnController.toggleBtn();
              themeController.toggleTheme();
            },
            icon: const Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              themeBtnController.toggleBtn();
              themeController.toggleTheme();
            },
            icon: const Icon(Icons.dark_mode),
          ),
        ],
      ),
    );
  }
}
