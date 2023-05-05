import 'package:elize/app/data/models/calendar_model_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:intl/intl.dart';

void showModal(String title, String message,
    {TextStyle? styleTilte, TextStyle? styleMessage}) {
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
          Text(title,
              style:
                  styleTilte ?? const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(message,
              style: styleMessage ??
                  const TextStyle(fontWeight: FontWeight.normal)),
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

enum TypeSnackBar { error, success, warning, info }

void showModalEvent(Event event) {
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
          Text(event.nombre,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          HtmlWidget(event.descripcion),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("Fecha de inicio: ",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('dd/MM/yyyy')
              .format(event.fechaInicio)),
            ],
          ),
          Row(
            children: [
              const Text("hora de inicio: ",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('hh:mm a')
              .format(event.fechaInicio)),
            ],
          ),
          Row(
            children: [
              const Text("Fecha de fin: ",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('dd/MM/yyyy').format(event.fechaFin)),
            ],
          ),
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

void showSnackBar(String message, {required TypeSnackBar type}) {
  // Get.snackbar(
  //   title,

  //   message,
  //   snackStyle: SnackStyle.FLOATING,
  //   snackPosition: SnackPosition.BOTTOM,
  //   backgroundColor: Get.theme.colorScheme.secondaryContainer,
  //   borderRadius: 10,
  //   margin: const EdgeInsets.all(10),
  //   colorText:  Get.theme.colorScheme.surface,
  // );

  // snackBar border redondeados y con margin without Get
  ScaffoldMessenger.of(Get.context!).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Expanded(
              child: Text(
            message,
            style: const TextStyle( fontSize: 12),
          )),
          if (type != TypeSnackBar.info)
            const SizedBox(
              width: 10,
            ),
          if (type != TypeSnackBar.info)
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
              },
              child: Text(
                "Entendido",
                style: TextStyle(
                  fontSize: 12,
                  color: type == TypeSnackBar.error
                      ? Colors.red
                      : type == TypeSnackBar.success
                          ? Colors.green
                          : type == TypeSnackBar.warning
                              ? Colors.orange
                              : Colors.blue,
                ),
              ),
            )
        ],
      ),
      backgroundColor: Get.theme.colorScheme.secondaryContainer,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.all(10),
      duration: const Duration(seconds: 3),
    ),
  );
}
