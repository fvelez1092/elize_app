import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class CreateResourceController extends GetxController {
  ResourcePersonalProvider rpp;

  CreateResourceController({required this.rpp});
  final isLoading = false.obs;

  final subjectSelected = "0".obs;

  List subjects = [
    {"id": "0", "name": "Seleccione una asignatura"},
  ];

  final curseParaleloSelected = "0".obs;
  List curseParalelo = [
    {"id": "0", "name": "Seleccione un curso y paralelo"},
  ];

  final modalityPartialSelected = "0".obs;
  List modalityPartial = [
    {"id": "0", "name": "Seleccione una modalidad - parcial"},
  ];

  late HomePersonalController controller;

  final state = true.obs;

  final formKey = GlobalKey<FormState>();

  // on init
  @override
  void onInit() {
    controller = Get.find<HomePersonalController>();
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo.add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }
    int count = 0;
    for (var element in controller.dataPartial!.parciales!) {
      modalityPartial.add({"id": element.idParcial, "name": "${element.nombre!} ${element.modalidadDetalle!}"});
      count++;
      if (element.enCurso == true) {
        modalityPartialSelected.value = count.toString();
      }
    }
    super.onInit();
  }

  Future<void> createResource() async {
    if (!formKey.currentState!.validate()) return;
    try {
      Get.focusScope!.unfocus();
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading.value = true;
      var idClase = subjects[int.parse(subjectSelected.value)]["id"];
      var idParcial = modalityPartial[int.parse(modalityPartialSelected.value)]["id"];

      var response = await rpp.createResource(
        idParcial: idParcial,
        idClase: idClase,
        nombre: nameResource.text.trim(),
        detalles: descripcionResource.text.trim(),
        archivos: files,
        idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
        idInstitucion: GlobalMemory.to.institution.idinstitucion,
        token: dashboardController.modules.token,
      );
      if (response["ok"]) {
        Get.back();
        showSnackBar(response["observacion"], type: TypeSnackBar.success);
      } else {
        showSnackBar(response["observacion"], type: TypeSnackBar.error);
      }
      // }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
    }
    isLoading.value = false;
    await EasyLoading.dismiss();
  }

  bool validate() {
    if (subjectSelected.value == "0") {
      showModal("Error", "Seleccione una asignatura");
      return false;
    }
    if (curseParaleloSelected.value == "0") {
      showModal("Error", "Seleccione un curso y paralelo");
      return false;
    }
    if (modalityPartialSelected.value == "0") {
      showModal("Error", "Seleccione una modalidad - parcial");
      return false;
    }
    if (nameResource.text.isEmpty) {
      showModal("Error", "Ingrese un nombre para la actividad");
      return false;
    }

    if (files.isEmpty) {
      showModal("Error", "Agregue un archivo de instrucciones");
      return false;
    }

    return true;
  }

  int totalWeight = 0;
  RxList<File> files = <File>[].obs;
  RxList<MyFiles> filesOld = <MyFiles>[].obs;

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
  TextEditingController descripcionResource = TextEditingController();

  void onChangeCurseParalelo(String value) {
    // find all subjects by idCursoParalelo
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
