import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DontDataWidget extends StatelessWidget {
  const DontDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.error_outline,
          color: Get.theme.colorScheme.primary,
          size: 60,
        ),
        Text(
          'No hay datos',
          style: TextStyle(
            color: Get.theme.colorScheme.primary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
