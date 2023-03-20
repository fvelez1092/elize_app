import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/data/providers/activitie_provider.dart';
import 'package:elize_app/app/data/models/class_room_response_model.dart';

class ClassActivitiesController extends GetxController {
  ActivitieProvider ap;
  late ClassRoom classRoom;

  final isLoading = false.obs;
  List<Activitie> listActivitiesActives = <Activitie>[];

  List<Activitie> listActivitiesFinish = <Activitie>[];

  ClassActivitiesController({required this.ap});

  @override
  void onReady() {
    super.onReady();
    // classRoom = Get.arguments as ClassRoom;
    fetchActivities();
  }

  Future<void> fetchActivities() async {
    try {
      isLoading.value = true;
      var response = await ap.getActivitiesClass(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: classRoom.id,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        // separar las actividades activas de las finalizadas from response.datos.aulaVirtual.botonTrabajar
        listActivitiesActives = response.datos
            .where((element) => element.aulaVirtual.botonTrabajar)
            .toList();
        listActivitiesFinish = response.datos.where((element) => !element.aulaVirtual.botonTrabajar).toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    isLoading.value = false;
  }
}
