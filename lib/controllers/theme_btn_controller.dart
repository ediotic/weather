import 'package:get/get.dart';

class ThemeBtnController extends GetxController {
  RxBool isDark = true.obs;

  void toggleBtn() {
    isDark.value = !isDark.value;
    
  }
}