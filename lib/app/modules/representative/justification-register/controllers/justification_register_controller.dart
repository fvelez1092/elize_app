import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/providers/representative/justification_provider.dart';
import 'package:elize/app/modules/representative/justification/controllers/justification_controller.dart';
import 'package:elize/app/modules/representative/qualification/controllers/qualification_controller.dart';
import 'package:elize/app/modules/representative/room-class/controllers/room_class_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class JustificationRegisterController extends GetxController {
  JustificationProvider jp;

  JustificationRegisterController({required this.jp});

  late final TextEditingController descriptionController;

  final isLoading = false.obs;

  final listTipoJustificativa = [
    {"name": "Justificación por día", "id": "1"},
    {"name": "Justificación por clase", "id": "2"},
  ];

  late List<Map> listRoomclass;

  // array obx para guardar las clases seleccionadas
  final classSelected = <Map>[].obs;

  final tipoJustificacionSelected = "0".obs;

  final files = <File>[].obs;

  final moreDyas = false.obs;

  final dateTextInitial = "".obs;
  final dateTextfinal = "".obs;

  DateTime? dateInitial;
  DateTime? dateEnd;

  @override
  void onInit() {
    descriptionController = TextEditingController();
    listRoomclass = Get.find<RoomClassController>()
        .list
        .map((element) => {"asignatura": element.asignatura, "id": element.idClase.toString()})
        .toList();
    super.onInit();
  }

  void pickFiles() async {
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(allowMultiple: true);
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
    }

    if (result != null) {
      files.addAll(result.paths.map((path) => File(path!)));
      // print(file!.path);
    } else {
      // User canceled the picker
    }
  }

  void removeFile(File file) {
    files.remove(file);
  }

  Future<void> registerJustification() async {
    if (descriptionController.text.isEmpty) {
      showSnackBar("Ingrese una descripción", type: TypeSnackBar.error);
      return;
    }
    if (dateTextInitial.value.isEmpty || dateInitial == null) {
      showSnackBar("Ingrese una fecha", type: TypeSnackBar.error);
      return;
    }
    if (moreDyas.value && (dateTextfinal.value.isEmpty || dateEnd == null)) {
      showSnackBar("Ingrese la fecha final", type: TypeSnackBar.error);
      return;
    }

    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      var qController = Get.find<QualificationController>();
      var response = await jp.registerJustification(
          idcursoparalelo: dashboardController.representativeSelected!.idcursoparalelo,
          idparcial: int.parse(qController.idPartialSelected.value),
          idperiodo: dashboardController.representativeSelected!.idperiodo,
          idmatricula: dashboardController.representativeSelected!.idmatricula,
          idpersonaRepresentante: GlobalMemory.to.institution.idpersona,
          idtipojustificacion: int.parse(listTipoJustificativa[int.parse(tipoJustificacionSelected.value)]["id"]!),
          clases: classSelected,
          fecha: [
            DateFormat('yyyy-MM-dd').format(dateInitial!),
            if (moreDyas.value) DateFormat('yyyy-MM-dd').format(dateEnd!)
          ],
          archivos: files,
          descripcion: descriptionController.text,
          idpersona: GlobalMemory.to.institution.idpersona,
          idusuario: GlobalMemory.to.institution.idusuario,
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          idPersonaEstudiante: dashboardController.modules.idpersonaEstudiante,
          token: dashboardController.modules.token);

      if (response.ok) {
        var jController = Get.find<JustificationController>();
        await jController.fetchJustifications();
        Get.back();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      // print(e);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
  }
}
