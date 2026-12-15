import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/comunication_receptors_provider.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PersonalCreateComunicationController extends GetxController {
  late bool isPersonal;
  final isLoading = false.obs;
  final isLoadingReceptors = false.obs;
  final isProgramated = false.obs;
  final isDraft = false.obs; // permitir respuesta
  final isResponse = false.obs;
  final maxFileSize = ApiConfig.maxFileSize;

  // ═══════════════════════════════════════════════════════════════════════════════
  // NUEVOS CAMPOS PARA MANEJAR TIPOS DE RESPUESTA
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Sistema simplificado - solo respuestas individuales
  /// Se elimina la selección de tipo de respuesta - todas son individuales por defecto

  final formKey = GlobalKey<FormState>();

  DateTime? dateEndResponse;
  TimeOfDay? timeEndRespone;
  final fechaActivitie = "".obs;

  final typeComSelected = "0".obs;
  List<Map<String, dynamic>> typeComs = [
    {"id": "0", "name": "Tipo de comunicación *", "enabled": false},
  ];

  final priorityComSelected = "0".obs;
  List<Map<String, dynamic>> priorities = [];

  TextEditingController asuntoController = TextEditingController();
  final descripcionResource = "".obs;
  // TextEditingController detalleController = TextEditingController();

  RxList<File> files = <File>[].obs;

  var stateCom = true.obs;
  RxList<Repector> recepts = <Repector>[].obs;

  ComunicationReceptorsProvider rp;
  PersonalComunicationProvider pcp;

  PersonalCreateComunicationController({required this.rp, required this.pcp});

  Future<void> createComunication() async {
    try {
      var personas = recepts.where((p0) => p0.selected.value);
      
      // Validar contenido no vacío
      bool isContentEmpty = descripcionResource.value.trim().isEmpty || 
                           descripcionResource.value.trim() == "<p></p>" ||
                           descripcionResource.value.trim() == "<p><br></p>";
      
      if (!formKey.currentState!.validate() || personas.isEmpty) {
        // poner el focus en el primer campo con error
        // obtener los controladores del formulario
        if (personas.isEmpty) {
          showSnackBar("Agrega al menos a una persona",
              type: TypeSnackBar.warning);
        }
        return;
      }
      if (isContentEmpty) {
        showSnackBar("El contenido de la comunicación es obligatorio",
            type: TypeSnackBar.warning);
        return;
      }
      if (maxFileSize < totalWeight) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
        return;
      }
      if (isResponse.value && dateEndResponse == null) {
        showSnackBar("Ingresa la fecha limite para enviar respuestas",
            type: TypeSnackBar.warning);
        return;
      }
      
      // Validar que si permite respuestas, debe seleccionar el tipo
      // NOTA: Ya no se requiere seleccionar tipo, todas las respuestas son individuales

      Get.focusScope!.unfocus();
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading.value = true;
      var typeComId = typeComs[int.parse(typeComSelected.value)]["id"];
      var prioId = priorities[int.parse(priorityComSelected.value)]["id"];
      var asunto = asuntoController.text;
      var detalle = descripcionResource.value;

      var personasReady = personas.map((e) => e.toJson()).toList();
      DateTime? fechaCaducidad = isResponse.value
          ?

          // unir fecha y hora
          DateTime(
              dateEndResponse!.year,
              dateEndResponse!.month,
              dateEndResponse!.day,
              timeEndRespone?.hour ?? dateEndResponse!.hour,
              timeEndRespone?.minute ?? dateEndResponse!.minute,
            )
          : null;
      var response = await pcp.postComunication(
          idTipo: typeComId,
          personas: personasReady,
          idPrioridad: prioId,
          asunto: asunto,
          detalle: detalle,
          respuesta: isResponse.value,
          fechaCaducidad: fechaCaducidad,
          files: files,
          token: dashboardController.modules.token,
          isPersonal: isPersonal
              ? 1
              : 0); // Tipo de respuesta eliminado - todas son individuales

      if (response.ok ?? false) {
        //  ToDo
        // print(response);

        Get.back();
        if (Get.isRegistered<PersonalComunicationController>()) {
          var cController = Get.find<PersonalComunicationController>();
          if (cController.isPersonal) {
            cController.fetchComunicationsPerso(isFirst: true);
          } else {
            cController.fetchComunicationsRepre(isFirst: true);
          }
        }
        showSnackBar(
            response.observacion ?? "Comunicación creada correctamente",
            type: TypeSnackBar.success);

        // Ya no navegar automáticamente - el docente accederá manualmente a los chats
        // desde la vista de comunicaciones activas cuando sea necesario
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "createComunication create_comunication personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
    // await 1.5.delay();
    // if (!formKey.currentState!.validate()) {
    //   // poner el focus en el primer campo con error
    //   // obtener los controladores del formulario

    //   return;
    // }
  }

  @override
  void onInit() {
    isPersonal = Get.arguments;
    PersonalComunicationController pcc = Get.find();
    var filters = pcc.filterComunication!;
    priorities
        .addAll(filters.prioridad!.map((e) => {"id": e.id, "name": e.nombre}));
    priorities.removeWhere((e) => e["id"] == 0);
    if (isPersonal) {
      typeComs.addAll(
          filters.tiposPersonal!.map((e) => {"id": e.id, "name": e.nombre}));
    } else {
      typeComs.addAll(filters.tiposRepresentante!
          .map((e) => {"id": e.id, "name": e.nombre}));
    }
    typeComs.removeWhere((e) => e["id"] == 0);

    super.onInit();
  }

  Future<void> getReceptors() async {
    if (recepts.isNotEmpty) {
      return Get.toNamed(Routes.personalStudentPick,
          arguments: recepts,
          parameters: {
            "title": "Seleccionar ${isPersonal ? "personal" : "estudiantes"}",
            "searchMultiple": "1"
          });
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
        
        // Si es personal (docente), filtrar su propio nombre de la lista
        if (isPersonal) {
          final currentUserId = GlobalMemory.to.institution.idpersona;
          recepts.removeWhere((receptor) => receptor.idPersona == currentUserId);
        }
        
        Get.toNamed(Routes.personalStudentPick,
            arguments: recepts,
            parameters: {
              "title": "Seleccionar ${isPersonal ? "personal" : "estudiantes"}",
              "searchMultiple": "1"
            });
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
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

      // if ((totalWeight + totalWeightOld) > maxFileSize) {
      if ((totalWeight) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
      totalWeight += File(imageCamera.path).lengthSync();
      // if ((totalWeight + totalWeightOld) > maxFileSize) {
      if ((totalWeight) > maxFileSize) {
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
}
