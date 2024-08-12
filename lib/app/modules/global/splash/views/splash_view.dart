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
                  Obx(
                    () => !controller.loading.value
                        ? const SizedBox.shrink()
                        : const CircularProgressIndicator(
                            // valueColor: AlwaysStoppedAnimation<Color>(
                            //   Get.theme.colorScheme.onPrimary,
                            // ),
                            strokeWidth: 2.5,
                          ),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    'Cargando...',
                    style: TextStyle(
                      color: Get.theme.colorScheme.onPrimary,
                      fontSize: 16,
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
                'Elize C.L.',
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
