import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/comunication_receptors_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:elize/app/helpers/logger_profile.dart';

  final logger = getLogger('CreateComunicationController');

class CreateComunicationController extends GetxController {
  final isLoading = false.obs;
  final isLoadingReceptors = false.obs;
  final formKey = GlobalKey<FormState>();
  RxList<Repector> recepts = <Repector>[].obs;
  TextEditingController asuntoController = TextEditingController();
  final descripcionResource = "".obs;
  // TextEditingController detalleController = TextEditingController();
  final maxFileSize = ApiConfig.maxFileSize;
  RxList<File> files = <File>[].obs;
  int totalWeight = 0;

  ComunicationReceptorsProvider rp;
  ComunicationProvider cp;

  CreateComunicationController({required this.rp, required this.cp});

  Future<void> createComunication() async {
    try {
      var personas = recepts.where((receptor) => receptor.selected.value);
      if (!formKey.currentState!.validate() || personas.isEmpty) {
        // poner el focus en el primer campo con error
        // obtener los controladores del formulario
        if (personas.isEmpty) {
          showSnackBar("Agrega al menos a una persona",
              type: TypeSnackBar.warning);
        }
        return;
      }

      // ═══════════════════════════════════════════════════════════════════
      // LIMITACIÓN REPRESENTANTE: SOLO UNA PERSONA A LA VEZ
      // ═══════════════════════════════════════════════════════════════════
      if (personas.length > 1) {
        showSnackBar(
            "Como representante, solo puedes enviar comunicaciones a una persona a la vez",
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
      // if (isResponse.value && dateEndResponse == null) {
      //   showSnackBar("Ingresa la fecha limite para enviar respuestas", type: TypeSnackBar.warning);
      //   return;
      // }

      Get.focusScope!.unfocus();
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading.value = true;
      // var typeComId = typeComs[int.parse(typeComSelected.value)]["id"];
      // var prioId = priorities[int.parse(priorityComSelected.value)]["id"];
      var asunto = asuntoController.text;
      var detalle = descripcionResource.value;

      var personasReady = personas.map((e) => e.toJson()).toList();
      // DateTime? fechaCaducidad = isResponse.value
      //     ?

      //     // unir fecha y hora
      //     DateTime(
      //         dateEndResponse!.year,
      //         dateEndResponse!.month,
      //         dateEndResponse!.day,
      //         timeEndRespone?.hour ?? dateEndResponse!.hour,
      //         timeEndRespone?.minute ?? dateEndResponse!.minute,
      //       )
      //     : null;

      // 🐛 DEBUG: Valores antes de enviar la comunicación
      logger.w('''
        CREANDO COMUNICACIÓN REPRESENTANTE:
         • Asunto: $asunto
         • Detalle: $detalle
         • Personas destinatarias: ${personasReady.map((p) => '${p['nombres']} ${p['apellidos']} (ID: ${p['idpersona']})').join(', ')}
         • ID Persona Estudiante: ${dashboardController.representativeSelected!.idpersonaEstudiante}
         • ID Representante: ${GlobalMemory.to.institution.idpersona}
         • ID Periodo: ${dashboardController.representativeSelected!.idperiodo}
         • Archivos adjuntos: ${files.length} archivo(s)
         • Token: ${dashboardController.modules.token.substring(0, 20)}...
      ''');
      
      var response = await cp.postComunication(
        personas: personasReady,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        idPEriodo: dashboardController.representativeSelected!.idperiodo,
        asunto: asunto,
        detalle: detalle,
        files: files,
        token: dashboardController.modules.token,
      );

      if (response.ok) {
        if(Get.isRegistered<ComunicationsController>()) {
          try{
            var cc = Get.find<ComunicationsController>();
            cc.fetchComunications(isFirst: true);
          } catch(e){
            logger.e(e);
          }
        }
        
        Get.back();
        // if (Get.isRegistered<PersonalComunicationController>()) {
        //   var cController = Get.find<PersonalComunicationController>();
        //   if (cController.isPersonal) {
        //     cController.fetchComunicationsPerso(isFirst: true);
        //   } else {
        //     cController.fetchComunicationsRepre(isFirst: true);
        //   }
        // }
        showSnackBar(response.observacion ?? "Comunicació creada correctamente",
            type: TypeSnackBar.success);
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

  Future<void> getReceptors() async {
    if (recepts.isNotEmpty) {
      return Get.toNamed(Routes.personalStudentPick,
          arguments: recepts,
          parameters: {
            "title": "Seleccionar personal",
            "searchMultiple": "0", // Representantes solo pueden seleccionar uno
            "isRepresentative": "1" // Identificar que es un representante
          });
    }
    try {
      isLoadingReceptors.value = true;
      var response = await rp.getPersonalApi(
        idperiodo: dashboardController.representativeSelected!.idperiodo,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        recepts.value = response.datos!;
        Get.toNamed(Routes.personalStudentPick,
            arguments: recepts,
            parameters: {
              "title": "Seleccionar personal",
              "searchMultiple": "0", // Representantes solo pueden seleccionar uno
              "isRepresentative": "1" // Identificar que es un representante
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
