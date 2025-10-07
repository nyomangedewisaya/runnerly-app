import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:runnerly_app/constructor.dart';
import 'package:runnerly_app/controllers/splash.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.put(SplashController());

    return Scaffold(
      backgroundColor: Constructor.runnerDarkBlue,
      body: Center(
        child: Obx(
          () => AnimatedOpacity(
            duration: const Duration(seconds: 2),
            opacity: controller.isLogoVisible.value ? 1.0 : 0.0,
            child: Image.asset(
              'assets/images/logo-name.png',
              width: Get.width * 0.6,
            ),
          ),
        ),
      ),
    );
  }
}
