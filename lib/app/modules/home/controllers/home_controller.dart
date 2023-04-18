import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/providers/activitie_pending_provider.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeController extends GetxController {
  ModulesProvider modulesProvider;
  ActivitiePendingProvider app;
  final refreshController = RefreshController(initialRefresh: false);
  List<Activitie> datos = [];
  final loadingActivities = true.obs;

  HomeController({
    required this.modulesProvider,
    required this.app,
  });
  @override
  void onInit() {
    super.onInit();
    fetchActivitiesPending();
  }

  Future<void> onRefreshData() async {
    await Get.find<ComunicationsController>().fetchDontReadComunications();
    await fetchActivitiesPending();

    refreshController.refreshCompleted();
  }

  Future<void> fetchActivitiesPending() async {
    loadingActivities.value = true;
    try {
      var response = await app.getActivitiesPending(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idestudiante: dashboardController.representativeSelected.idestudiante,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idMatricula: dashboardController.representativeSelected.idmatricula,
          token: dashboardController.modules.token);
      if (response.ok == true) {
        datos = response.datos;
      } else {
        // logout
        GlobalMemory.to.logout();
        Get.snackbar('Error', response.observacion);
      }
    } catch  ( e ) {
      if (kDebugMode) {
        print(e);
      }
    }

    loadingActivities.value = false;
  }
}
