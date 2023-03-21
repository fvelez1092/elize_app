import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/data/providers/activitie_provider.dart';
import 'package:elize_app/app/data/models/class_room_response_model.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ClassActivitiesController extends GetxController {
  ActivitieProvider ap;
  late ClassRoom classRoom;

  final isLoading = false.obs;
  RxList<Activitie> listActivitiesActives = <Activitie>[].obs;

  RxList<Activitie> listActivitiesFinish = <Activitie>[].obs;

  ClassActivitiesController({required this.ap});

  final refreshController = RefreshController(initialRefresh: false);

  @override
  void onInit() {
    super.onInit();
    classRoom = Get.arguments as ClassRoom;
  }

  @override
  void onReady() {
    super.onReady();

    fetchActivities(isFirst: true);
  }

  Future<void> fetchActivities({bool isFirst = false}) async {
    try {
      // know if refrescontroller is refreshing or loading more

      if (refreshController.isRefresh || isFirst) {
        isLoading.value = true;
        listActivitiesActives.clear();
        listActivitiesFinish.clear();
      }
      // isLoading.value = true;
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
        listActivitiesActives.value = response.datos
            .where((element) => element.aulaVirtual.botonTrabajar)
            .toList();
        listActivitiesFinish.value = response.datos
            .where((element) => !element.aulaVirtual.botonTrabajar)
            .toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    isLoading.value = false;
    refreshController.refreshCompleted();
    refreshController.loadComplete();
  }
}
