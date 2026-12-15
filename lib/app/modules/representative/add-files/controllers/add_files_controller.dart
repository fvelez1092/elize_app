import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/data/providers/representative/refres_activitie_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/representative/class-activities/controllers/class_activities_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/representative/room-class-task/controllers/room_class_task_controller.dart';
import 'package:elize/app/modules/representative/task/controllers/task_controller.dart';
import 'package:elize/app/modules/student/home-student/controllers/student_home_controller.dart';

import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

final logger = getLogger('AddFilesController');

class AddFilesController extends GetxController {
  bool isFile = false;
  RxList filesOldView = <MyFiles>[].obs;
  var filesOld = <MyFiles>[];
  
  final maxFileSize = ApiConfig.maxFileSize;

  late Activitie activitie;
  RxList<File> files = <File>[].obs;
  // int maxFiles = 10;
  // peso maximo en MB
  // weight total of files
  int totalWeight = 0;
  final TextEditingController comentController = TextEditingController();

  RefreshActivitieProvider refreshActivitieProvider;

  final isLoading = false.obs;

  AddFilesController({required this.refreshActivitieProvider});

  @override
  void onInit() {
    isFile = Get.arguments["isFile"];
    activitie = Get.arguments["activitie"];
    if (isFile) {
      filesOld.addAll(Get.arguments["files"]);
      for (var element in filesOld) {
        filesOldView.add(element);
        totalWeight += element.size;
      }
      //  CREATE FILE from path url
    }
    comentController.text = activitie.detalleMesaTrabajo.comentario ?? "";

    super.onInit();
  }

  void pickFilesAction({List<PlatformFile>? result, XFile? imageCamera}) async {
    if (result != null) {
      var listFiles = result
          .map((pickedFile) => pickedFile.path)
          .whereType<String>()
          .map(File.new)
          .toList();
      // if (files.length + listFiles.length > maxFiles) {
      //   // Si se ha superado el número máximo de archivos permitidos,
      //   // muestra un mensaje de error
      //   showModal(
      //       "Error",
      //       "No puedes agregar más de $maxFiles archivos. "
      //           "Elimina algunos archivos para poder agregar más.");
      // }
      //  else {
      // Si el peso total de los archivos no supera el peso máximo permitido,
      // List<String> fileDontAdd = [];
      for (final file in listFiles) {
        // if (file.lengthSync() > maxFileSize) {
        // Si el peso de un archivo supera el peso máximo permitido,
        // muestra un mensaje de error
        // fileDontAdd.add(file.path);
        // } else {
        files.add(file);
        totalWeight += file.lengthSync();
        // }
      }
      // if (fileDontAdd.isNotEmpty) {
      //   showModal(
      //       "Error",
      //       "Algunos archivos no se pudieron agregar porque superan el peso "
      //           "máximo permitido de ${maxFileSize / 1024 ~/ 1024} MB.");
      // }
      // }
      if (totalWeight > maxFileSize) {
        // Si el peso total de los archivos supera el peso máximo permitido,
        // muestra un mensaje de error
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
      totalWeight += File(imageCamera.path).lengthSync();
      if ((totalWeight + totalWeight) > maxFileSize) {
        showModal(
            "Error",
            "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                "Elimina algunos archivos por favor.");
      }
    }
  }

  Future<void> sendFiles() async {
    try {
      if (isFile) {
        if (filesOldView.length == filesOld.length && files.isEmpty) {
          showModal("Error", "Debes agregar al menos un archivo.");
          return;
        }
        if (maxFileSize < totalWeight) {
          showModal(
              "Error",
              "has superado el peso máximo permitido de ${maxFileSize / 1024 / 1024} MB. "
                  "Elimina algunos archivos por favor.");
          return;
        }
      } else {
        if (comentController.text.isEmpty) {
          showModal("Error", "Debes agregar un comentario.");
          return;
        }
      }
      if (isLoading.value) return;
      isLoading.value = true;
      final response = await refreshActivitieProvider.postActivitieFile(
        comentario: !isFile ? comentController.text : null,
        files: files,
        filesOld: filesOld,
        idPeriodo: dashboardController.representativeSelected!.idperiodo,
        idestudiante: dashboardController.representativeSelected!.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idclase: activitie.detalleActividad.idclase,
        idparcial: activitie.detalleActividad.idparcial,
        idactividad: activitie.detalleActividad.idactividad,
        idusuario: GlobalMemory.to.accessType.idtipoAcceso,
        token: dashboardController.modules.token,
      );
      if (response.ok == true) {
        // if have push activity detail
        if (Get.isRegistered<ClassActivitiesController>()) {
          await Get.find<ClassActivitiesController>()
              .fetchActiveTask(isFirst: true);
          await Get.find<ClassActivitiesController>()
              .fetchFinishTask(isFirst: true);
          await Get.find<RoomClassTaskController>()
              .fetchActiveTask(isFirst: true);
          await Get.find<RoomClassTaskController>()
              .fetchFinishTask(isFirst: true);

          Get.find<TaskController>().fetchFinishTask(isFirst: true);
          Get.find<TaskController>().fetchActiveTask(isFirst: true);
          if(GlobalMemory.to.isStudent) {
            Get.find<StudentHomeController>().fetchActivitiesPending();
          }else {
          Get.find<HomeController>().fetchActivitiesPending();
          }

        } else {
          await Get.find<TaskController>().fetchFinishTask(isFirst: true);
          await Get.find<TaskController>().fetchActiveTask(isFirst: true);
          if(GlobalMemory.to.isStudent) {
            Get.find<StudentHomeController>().fetchActivitiesPending();
          }else {
            Get.find<HomeController>().fetchActivitiesPending();
          }
        }
        Get.back();
        Get.back();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
      } else {
        // logout
        // GlobalMemory.to.logout();
        showSnackBar(response.observacion, type: TypeSnackBar.error);
      }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.warning);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "sendFiles addfiles representative | student",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }
}
