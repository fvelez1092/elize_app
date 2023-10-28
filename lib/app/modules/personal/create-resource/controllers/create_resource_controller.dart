import 'dart:io';

import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateResourceController extends GetxController {
  final isLoading = false.obs;

  final subjectSelected = "0".obs;

  List subjects = [
    {"id": "0", "name": "Seleccione una asignatura"},
  ];

  final curseParaleloSelected = "0".obs;
  List curseParalelo = [
    {"id": "0", "name": "Seleccione un curso y paralelo"},
  ];

  final modalitySelected = "0".obs;
  List modalityPartial = [
    {"id": "0", "name": "Seleccione una modalidad"},
  ];

  final state = true.obs;

  // on init
  @override
  void onInit() {
    var controller = Get.find<HomePersonalController>();
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo.add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }
    for (var element in controller.dataPartial!.modoCalificacion!) {
      modalityPartial.add({"id": element.idModo, "name": element.nombre});
    }

    super.onInit();
  }

  int totalWeight = 0;
  RxList<File> files = <File>[].obs;

  void pickFiles() async {
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(allowMultiple: true);
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    if (result != null) {
      var listFiles = result.paths.map((path) => File(path!)).toList();
      for (final file in listFiles) {
        files.add(file);
        totalWeight += file.lengthSync();
      }

      if (totalWeight > maxWeight) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxWeight / 1024 / 1024} MB. "
                "Elimina algunos archivos porfavor.");
      }
    }
  }

  void removeFile(int index) {
    totalWeight -= files[index].lengthSync();
    files.removeAt(index);
  }

  TextEditingController nameResource = TextEditingController();

  void onChangeCurseParalelo(String value) {
    // find all subjects by idCursoParalelo
    var controller = Get.find<HomePersonalController>();
    var idCursoParalelo = curseParalelo[int.parse(value)]["id"];
    var listSubjects =
        controller.dataPartial!.clases!.where((element) => element.idCursoParalelo == idCursoParalelo).toList();
    subjects.clear();
    subjects.add({"id": "0", "name": "Seleccione una asignatura"});
    for (var element in listSubjects) {
      subjects.add({"id": element.idClase, "name": element.asignatura});
    }
    subjectSelected.value = "0";
    // refresh
    subjectSelected.refresh();
  }
}
