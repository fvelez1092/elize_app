import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Stack(children: [
        SizedBox(
          height: Get.height,
          width: Get.width,
          // color: Colors.red.shade100,
          child: Image.asset('assets/images/portada.png', fit: BoxFit.cover),
        ),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LogoWidget(
                height: Get.height * 0.1,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Get.theme.colorScheme.onPrimary,
                    ),
                    strokeWidth: 1.5,
                  ),
                  const SizedBox(width: 20),
                  Text(
                    'Cargando...',
                    style: TextStyle(
                      color: Get.theme.colorScheme.onPrimary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 50,
          right: 10,
          left: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Desarrollado por ',
                style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                'Elize C.L ',
                style: TextStyle(
                  color: Get.theme.colorScheme.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        )
      ]),
    );
  }
}
