import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        // color: Colors.red.shade100,
        child: Image.asset('assets/images/inicio.jpg', fit: BoxFit.cover),
      ),
    );
  }
}
