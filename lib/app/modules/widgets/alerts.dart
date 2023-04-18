import 'package:elize/app/data/models/calendar_model_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:intl/intl.dart';

void showModal(String title, String message, {TextStyle? styleTilte, TextStyle? styleMessage}) {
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
          Text(title, style:styleTilte ?? const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10), 
          Text(message , style: styleMessage ?? const TextStyle(fontWeight: FontWeight.normal)),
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
          Text(event.nombre , style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          HtmlWidget(event.descripcion),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("Fecha de inicio: ", style:  TextStyle(fontWeight: FontWeight.bold)),
              Text(DateFormat('dd/MM/yyyy').format(event.fechaInicio)),
            ],
          ),
          Row(
            children: [
              const Text("Fecha de fin: ", style:  TextStyle(fontWeight: FontWeight.bold)),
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

void showSnackBar(String title, String message, {String type = "error"}) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.white,
    borderRadius: 10,
    margin: const EdgeInsets.all(10),
    borderColor: type == "error" ? Colors.red : Get.theme.colorScheme.primary,
    borderWidth: 2,
    // textStyle: TextStyle(color: Colors.white),
    icon: const Icon(
      Icons.error,
      color: Colors.white,
    ),
  );
}
