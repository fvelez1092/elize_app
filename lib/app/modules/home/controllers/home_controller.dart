import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/providers/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/data/providers/total_home_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeController extends GetxController {
  // ModulesProvider modulesProvider;
  ActivitiePendingProvider app;
  ComunicationProvider cp;
  TotalHomeProvider totalHomeProvider;
  final refreshController = RefreshController(initialRefresh: false);
  final pendingActivity = <Activitie>[].obs;
  final dontReadComunications = <Comunication>[].obs;
  final totalDeuda = "0".obs;
  final totalTareas = 0.obs;
  bool more5 = false;
  final loadingActivities = false.obs;
  final loadingADrComunications = false.obs;

  HomeController({
    // required this.modulesProvider,
    required this.app,
    required this.cp,
    required this.totalHomeProvider,
  });

  @override
  void onReady() async {
    super.onReady();
    onRefreshData();
  }

  Future<void> onRefreshData() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('No Tienes Conexión a Internet', type: TypeSnackBar.warning);
      refreshController.refreshCompleted();
      return;
    }
    await fetchActivitiesPending();
    await fetchDontReadComunications();
    await fetchTotales();
    refreshController.refreshCompleted();
  }

  Future<void> fetchTotales() async {
    try {
      var response = await totalHomeProvider.getTotal(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
      );
      if (response.ok) {
        totalDeuda.value = response.datos![0].dedua.toString();
        totalTareas.value = response.datos![0].total;
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      // showSnackBar("", type: TypeSnackBar.warning);
    }
  }

  Future<void> fetchDontReadComunications() async {
    try {
      loadingADrComunications.value = true;
      var response = await cp.getDontReadComunication(
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      if (response.ok) {
        dontReadComunications.value = response.datos!;
        // sort by date desc
        dontReadComunications.sort(
            (a, b) => b.fechaComunicacion!.compareTo(a.fechaComunicacion!));
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
      // limit 5
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(dontEthernet, type: TypeSnackBar.warning);
    }
    loadingADrComunications.value = false;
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
        // if more than 5 activities, show only 5
        // if (response.datos!.length > 5) {
        //   pendingActivity.assignAll(response.datos.sublist(0, 5));
        //   more5 = true;
        // } else {
        // pendingActivity.assignAll(response.datos);
        // }
        pendingActivity.value = response.datos;
        // pendingActivity.value = [];
      } else {
        // logout
        // GlobalMemory.to.logout();
        showSnackBar(response.observacion, type: TypeSnackBar.error);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(dontEthernet, type: TypeSnackBar.warning);
    }

    loadingActivities.value = false;
  }

  void addComunication(Comunication comunication) {
    // recorrer comunicaciones para meterla antes de que la fecha sea mayor
    // bool bandera = false;
    // for (var i = 0; i < dontReadComunications.length; i++) {
    //   if (comunication.fechaComunicacion!
    //       .isBefore(dontReadComunications[i].fechaComunicacion!)) {
    //     dontReadComunications.insert(i, comunication);
    //     bandera = true;
    //     return;
    //   }
    // }
    // if (!bandera) {
    //   dontReadComunications.add(comunication);
    // }
    // only push home becose is rigth now
    dontReadComunications.insert(0, comunication);
  }
}
