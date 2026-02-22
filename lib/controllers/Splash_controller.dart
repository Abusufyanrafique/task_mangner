import 'package:get/get.dart';
import 'dart:async';

import 'package:task_app/ui/screens/home_screen.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    navigateToHome();
  }

  void navigateToHome() async {
    await Future.delayed(Duration(seconds: 3));
    Get.off(() => HomeScreen());
  }
}