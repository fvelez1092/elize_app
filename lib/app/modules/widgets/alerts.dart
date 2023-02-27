import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:elize_app/app/modules/widgets/my_button_widget.dart';

void showModal(String title, String message) {
  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      contentPadding: const EdgeInsets.all(30),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(message),
          const SizedBox(height: 20),
          MyButtonWidget(
            onPressed: () {
              Get.back();
            },
            text: "Entendido",
          )
        ],
      ),
    ),
  );
}

void showSnackBar(String title, String message, {String type = "error"}) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.white,
    borderRadius: 10,
    margin: const EdgeInsets.all(10),
    borderColor: type == "error"?Colors.red : Get.theme.colorScheme.primary,
    borderWidth: 2,
    // textStyle: TextStyle(color: Colors.white),
    icon: const Icon(
      Icons.error,
      color: Colors.white,
    ),
  );
}
