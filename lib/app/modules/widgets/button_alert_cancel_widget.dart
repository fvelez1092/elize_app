import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ButtonAlertCancelWidget extends StatelessWidget {
  const ButtonAlertCancelWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return TextButton(
      onPressed: () {
        Get.back(result: false);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          "Cancelar",
          style: TextStyle(color: Get.theme.colorScheme.onPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      // color: ColorsApp.red,
    );
  }
}
