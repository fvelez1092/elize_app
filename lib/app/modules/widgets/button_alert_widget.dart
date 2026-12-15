import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ButtonAlertWidget extends StatelessWidget {
  const ButtonAlertWidget({super.key, this.colorBtnConfirm, this.textBtnConfirm, required this.onPressed});
  final Color? colorBtnConfirm;
  final String? textBtnConfirm;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ElevatedButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            backgroundColor: colorBtnConfirm ?? Get.theme.colorScheme.onPrimaryContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child: Text(textBtnConfirm ?? "Aceptar", style: TextStyle(color: Get.theme.colorScheme.surface)),
          // color: ColorsApp.green,
        );
  }
}