import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/providers/modules_provider.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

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
    ),
  );
}
