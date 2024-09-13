import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/receptors_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_receptors.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PersonalCreateComunicationController extends GetxController {
  late bool isPersonal;
  final isLoading = false.obs;
  final isLoadingReceptors = false.obs;
  final isProgramated = false.obs;
  final isDraft = false.obs;

  DateTime? dateProgramatedSelected;
  TimeOfDay? timeProgramatedSelected;

  final typeComSelected = "0".obs;
  List<Map<String, dynamic>> typeComs = [
    {"id": "0", "name": "Tipo de comunicación *"},
  ];

  final priorityComSelected = "0".obs;
  List<Map<String, dynamic>> priorities = [];

  TextEditingController asuntoController = TextEditingController();
  TextEditingController detalleController = TextEditingController();

  RxList<File> files = <File>[].obs;

  var stateCom = true.obs;
  RxList<Repector> recepts = <Repector>[].obs;

  PersonalComunicationReceptorsProvider rp;

  PersonalCreateComunicationController({required this.rp});

  Future<void> createComunication() async {
    isLoading.value = true;
    await 1.5.delay();
    isLoading.value = false;
  }

  @override
  void onInit() {
    isPersonal = Get.arguments;
    PersonalComunicationController pcc = Get.find();
    var filters = pcc.filterComunication!;
    priorities.addAll(filters.prioridad!.map((e) => {"id": e.id, "name": e.nombre}));
    priorities.removeWhere((e) => e["id"] == 0);
    if (isPersonal) {
      typeComs.addAll(filters.tiposPersonal!.map((e) => {"id": e.id, "name": e.nombre}));
    } else {
      typeComs.addAll(filters.tiposRepresentante!.map((e) => {"id": e.id, "name": e.nombre}));
    }
    typeComs.removeWhere((e) => e["id"] == 0);

    super.onInit();
  }

  Future<void> getReceptors() async {
    if (recepts.isNotEmpty) {
      return Get.toNamed(Routes.personalStudentPick,
          arguments: recepts, parameters: {"title": "Seleccionar ${isPersonal ? "personal" : "estudiantes"}"});
    }
    try {
      isLoadingReceptors.value = true;
      var response = await rp.getReceptorsApi(
          idperiodo: GlobalMemory.to.periodSelected.idperiodo,
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          token: dashboardController.modules.token,
          idpersona: GlobalMemory.to.institution.idpersona,
          isPersonal: isPersonal ? 1 : 0);
      if (response.ok ?? false) {
        recepts.value = response.datos!;
        Get.toNamed(Routes.personalStudentPick,
            arguments: recepts, parameters: {"title": "Seleccionar ${isPersonal ? "personal" : "estudiantes"}"});
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getReceptors create comunication personal",
          token: dashboardController.modules.token);
    } finally {
      isLoadingReceptors.value = false;
    }
  }

  int totalWeight = 0;

  void pickFilesAction({FilePickerResult? result, XFile? imageCamera}) async {
    if (result != null) {
      var listFiles = result.paths.map((path) => File(path!)).toList();
      for (final file in listFiles) {
        files.add(file);
        totalWeight += file.lengthSync();
      }

      // if ((totalWeight + totalWeightOld) > maxWeight) {
      if ((totalWeight) > maxWeight) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxWeight / 1024 / 1024} MB. "
                "Elimina algunos archivos porfavor.");
      }
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
      totalWeight += File(imageCamera.path).lengthSync();
      // if ((totalWeight + totalWeightOld) > maxWeight) {
      if ((totalWeight) > maxWeight) {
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
}
