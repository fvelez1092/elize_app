import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PreloaderNumberWidget extends StatelessWidget {
  const PreloaderNumberWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
        width: 25,
        height: 25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Get.theme.colorScheme.inverseSurface,
        ));
  }
}
