import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-resource/controllers/personal_resource_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateResourceController extends GetxController {
  PersonalResourceProvider rpp;
  PersonalResourceController? personalResourceController;
  bool inSubject = false;

  PersonalResource? edit;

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

  final maxFileSize = ApiConfig.maxFileSize;

  late HomePersonalController controller;

  final state = true.obs;

  final formKey = GlobalKey<FormState>();

  // on init
  @override
  void onInit() {
    controller = Get.find<HomePersonalController>();
    edit = Get.arguments;
    for (var element in controller.dataPartial!.cursosParalelos!) {
      curseParalelo
          .add({"id": element.idCursoParalelo, "name": element.cursoParalelo});
    }
    int count = 0;
    for (var element in controller.dataPartial!.parciales!) {
      modalityPartial.add({
        "id": element.idParcial,
        "name": "${element.nombre!} ${element.modalidadDetalle!}"
      });
      count++;
      if (element.enCurso == true) {
        modalityPartialSelected.value = count.toString();
      }
    }
    if (Get.isRegistered<PersonalResourceController>()) {
      personalResourceController = Get.find<PersonalResourceController>();
      inSubject = true;
      // modeCalificationSelected.value =
      //     // al indice donde el id es igual a 1
      //     modeCalification.indexWhere((element) => element["id"] == 1).toString();
    }
    if (edit != null) {
      nameResource.text = edit!.nombre!;
      descripcionResource.value = edit!.detalles ?? "";
      filesOld = edit!.archivos ?? [];
      filesOldView.value = edit!.archivos ?? [];
      totalWeightOld = edit!.archivos?.fold(
              0, (previousValue, element) => previousValue! + element.size) ??
          0;
    }
    super.onInit();
  }

  Future<void> createResource() async {
    try {
      if ((totalWeight + totalWeightOld) > maxFileSize) {
        return showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
      Get.focusScope!.unfocus();
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading.value = true;
      // var s: curseParalelo[int.parse(curseParaleloSelected.value)]["id"];
      var idClase = inSubject
          ? personalResourceController!.subject.idClase
          : subjects[int.parse(subjectSelected.value)]["id"];
      var idParcial = inSubject
          ? personalResourceController!.partialSelected.idParcial
          : modalityPartial[int.parse(modalityPartialSelected.value)]["id"];

      var response = await rpp.createResource(
        id: edit?.id,
        idParcial: idParcial,
        idClase: idClase,
        nombre: nameResource.text.trim(),
        detalles: descripcionResource.value.trim(),
        archivos: files,
        filesOld: filesOld,
        idPeriodo: GlobalMemory.to.periodSelected.idperiodo,
        idInstitucion: GlobalMemory.to.institution.idinstitucion,
        token: dashboardController.modules.token,
      );
      if (response.ok!) {
        Get.back();
        if (Get.isRegistered<PersonalResourceController>()) {
          Get.find<PersonalResourceController>().getData();
        }
        showSnackBar(response.observacion, type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(
              response.observacion ??
                  "Error al ${edit != null ? "modificar" : "crear"} el recurso",
              type: TypeSnackBar.warning);
        }
      }
      // }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: edit?.id != null ? "put" : "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "createResource resource personal ",
          token: dashboardController.modules.token);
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
  int totalWeightOld = 0;
  RxList<File> files = <File>[].obs;
  RxList<MyFiles> filesOldView = <MyFiles>[].obs;
  List<MyFiles> filesOld = <MyFiles>[];

  void pickFilesAction({List<PlatformFile>? result, XFile? imageCamera}) async {
    if (result != null) {
      var listFiles = result
          .map((pickedFile) => pickedFile.path)
          .whereType<String>()
          .map(File.new)
          .toList();
      for (final file in listFiles) {
        files.add(file);
        totalWeight += file.lengthSync();
      }

      if ((totalWeight + totalWeightOld) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
      totalWeight += File(imageCamera.path).lengthSync();
      if ((totalWeight + totalWeightOld) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
  }

  void removeFile(int index) {
    totalWeight -= files[index].lengthSync();
    files.removeAt(index);
  }

  void removeFilesOld(int index) {
    totalWeightOld -= filesOld[index].size;
    filesOldView.removeAt(index);
    // filesOld[index].eliminado = true;
    // totalWeight -= filesOld[index].size;
  }

  TextEditingController nameResource = TextEditingController();
  final descripcionResource = "".obs;

  void onChangeCurseParalelo(String value) {
    // find all subjects by idCursoParalelo
    var idCursoParalelo = curseParalelo[int.parse(value)]["id"];
    var listSubjects = controller.dataPartial!.clases!
        .where((element) => element.idCursoParalelo == idCursoParalelo)
        .toList();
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
