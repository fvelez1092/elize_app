import 'dart:io';

import 'package:elize_app/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddFilesController extends GetxController {
  bool isFile = false;
  RxList<File> files = <File>[].obs;
  int maxFiles = 10;
  // peso maximo en MB
  int maxWeight = 10 * 1024 * 1024;
  final TextEditingController comentController = TextEditingController();

  @override
  void onInit() {
    isFile = Get.arguments;
    super.onInit();
  }

  void pickFiles() async {
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(allowMultiple: true);

    if (result != null) {
      var listFiles = result.paths.map((path) => File(path!)).toList();
      if (files.length + listFiles.length > maxFiles) {
        // Si se ha superado el número máximo de archivos permitidos,
        // muestra un mensaje de error
        showModal(
            "Error",
            "No puedes agregar más de $maxFiles archivos. "
                "Elimina algunos archivos para poder agregar más.");
      } else {
        // Si el peso total de los archivos no supera el peso máximo permitido,
        List<String> fileDontAdd = [];
        for (final file in listFiles) {
          if (file.lengthSync() > maxWeight) {
            // Si el peso de un archivo supera el peso máximo permitido,
            // muestra un mensaje de error
            fileDontAdd.add(file.path);
          } else {
            files.add(file);
          }
        }
        if (fileDontAdd.isNotEmpty) {
          showModal(
              "Error",
              "Algunos archivos no se pudieron agregar porque superan el peso "
                  "máximo permitido de ${maxWeight / 1024 ~/ 1024} MB.");
        }
      }
    }
  }
}
