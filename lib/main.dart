import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/providers/modules_provider.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/routes/app_pages.dart';

void main() async {
  await GetStorage.init();
  Get.put(GlobalMemory());
  Get.put(ModulesProvider());

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Elize",
      theme: lightTheme,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      defaultTransition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
      builder: EasyLoading.init(
          // builder: DevicePreview.appBuilder,
          ),
    ),
  );
  configLoading();
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 1500)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.light
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.green
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.yellow
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = false
    // ..userInteractions = false

    //dont can let back
    ..dismissOnTap = true;
  // ..customAnimation = CustomAnimation();
}
