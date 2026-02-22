import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_app/Utils/app_text.dart';
import 'package:task_app/controllers/Splash_controller.dart';


class SplashScreen extends StatelessWidget {

  final SplashController controller = Get.put(SplashController());

   SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Logo
           Icon(Icons.task_alt , size: 80,),
            SizedBox(height: 20),

            Text(
              AppText.appName,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 10),

            Text(
              AppText.appDescription,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}