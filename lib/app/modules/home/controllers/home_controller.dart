import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/data/providers/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/services/one_signal.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeController extends GetxController {
  ModulesProvider modulesProvider;
  ActivitiePendingProvider app;
  ComunicationProvider cp;
  final refreshController = RefreshController(initialRefresh: false);
  final pendingActivity = <Activitie>[].obs;
  final dontReadComunications = <Comunication>[].obs;
  bool more5 = false;
  final loadingActivities = false.obs;
  final loadingADrComunications = false.obs;

  HomeController({
    required this.modulesProvider,
    required this.app,
    required this.cp,
  });
  

  @override
  void onReady() async {
    super.onReady();
    onRefreshData();
    // 2.delay(()async {
    //   var notification = GlobalMemory.to.haveNotification();
    // if (notification != null) {
    //   // remove notification
    //   gotoNotification(
    //       c: Comunication.fromJson(notification.datos.toJson()),tab: notification.tab,idRepresentative: notification.datos.idpersonaEstudiante);
    //   await GlobalMemory.to.removeNotification();
    //   // if (notification.type == 'comunicacion') {
    //   //   // Get.toNamed(Routes.COMUNICATIONS);
    //   // } else if (notification.type == 'actividad') {
    //   //   // Get.toNamed(Routes.ACTIVITIES);
    //   // }
    // }
    // });
    
  }

 

  Future<void> onRefreshData() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('ups!', 'No Tienes Conexión a Internet');
      refreshController.refreshCompleted();
      return;
    }
    await fetchDontReadComunications();
    await fetchActivitiesPending();
    refreshController.refreshCompleted();
  }

  Future<void> fetchDontReadComunications() async {
    try {
      loadingADrComunications.value = true;
      var response = await cp.getDontReadComunication(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      dontReadComunications.value = response.datos;
      // sort by date desc
      dontReadComunications
          .sort((a, b) => b.fechaComunicacion!.compareTo(a.fechaComunicacion!));
      // limit 5
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar("ups", dontEthernet);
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
        if (response.datos.length > 5) {
          pendingActivity.assignAll(response.datos.sublist(0, 5));
          more5 = true;
        } else {
          pendingActivity.assignAll(response.datos);
        }
        // pendingActivity.value = response.datos;
        // pendingActivity.value = [];
      } else {
        // logout
        GlobalMemory.to.logout();
        Get.snackbar('Error', response.observacion);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar("ups", dontEthernet);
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
