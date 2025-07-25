import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/providers/representative/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/representative/comunication/comunication_provider.dart';
import 'package:elize/app/data/providers/representative/total_home_provider.dart';
import 'package:elize/app/modules/representative/comunications-detail/controllers/comunication_detail_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:flutter/material.dart';

// import 'package:pull_to_refresh/pull_to_refresh.dart';

final _logger = Logger();

class HomeController extends GetxController {
  // ModulesProvider modulesProvider;
  ActivitiePendingProvider app;
  ComunicationProvider cp;
  TotalHomeProvider totalHomeProvider;
  // final refreshController = RefreshController(initialRefresh: false);
  final pendingActivity = <Activitie>[].obs;
  final dontReadComunications = <Comunication>[].obs;
  final comunicationsToShowInHome = <Comunication>[].obs;
  final totalDeuda = 0.0.obs;
  final totalTareas = 0.obs;
  bool more5 = false;
  final loadingActivities = false.obs;
  final loadingADrComunications = false.obs;
  final loadingTotal = false.obs;

  // Variables para scroll infinito de comunicaciones
  late ScrollController scrollControllerComunications;
  int comunicationsPage = 1; // Página actual de comunicaciones
  bool noMoreComunications = false; // Indica si no hay más comunicaciones

  HomeController({
    // required this.modulesProvider,
    required this.app,
    required this.cp,
    required this.totalHomeProvider,
  }) {
    // ✅ Inicializar ScrollController en el constructor para evitar LateInitializationError
    scrollControllerComunications = ScrollController();
  }

  @override
  void onReady() async {
    super.onReady();
    onRefreshData();
  }

  @override
  void onInit() {
    super.onInit();
    
  }

  @override
  void onClose() {
    // Limpiar recursos del ScrollController
    scrollControllerComunications.dispose();
    super.onClose();
  }

  Future<void> onRefreshData() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      // refreshController.refreshCompleted();
      return;
    }
    // if (!GlobalMemory.to.isPersonal) {
    // await Future.wait([
    await fetchTotales();
    await fetchActivitiesPending();
    await fetchDontReadComunications();
    // ]);
    // }
    // refreshController.refreshCompleted();
  }

  Future<void> fetchTotales() async {
    try {
      loadingTotal.value = true;
      var response = await totalHomeProvider.getTotal(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
      loadingTotal.value = false;
      if (response.ok) {
        totalDeuda.value = response.datos![0].dedua is int
            ? response.datos![0].dedua.toDouble()
            : response.datos![0].dedua;
        // totalDeuda.value = 88;
        totalTareas.value = response.datos![0].total;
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
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchTotales home repre",
          token: dashboardController.modules.token);
      // showSnackBar("", type: TypeSnackBar.warning);
    }
    loadingTotal.value = false;
  }

  Future<void> fetchDontReadComunications() async {
    try {
      try {
        if (GlobalMemory.to.dataNotification != null) {
          // esperar a que se monte
          while (!Get.isRegistered<ComunicationDetailController>()) {
            await Future.delayed(const Duration(milliseconds: 200));
            // si estoy cargando aguantarme hasta que termine de cargar

              while (Get.find<ComunicationDetailController>().isLoading.value) {
                await Future.delayed(const Duration(milliseconds: 200));
              }
            // si no estoy cargando, salir del while
            break;
          }
        }
      } catch (e, s) {
        showSnackBar(
            "Error al esperar a que termine de cargar detalle de comunicacion",
            type: TypeSnackBar.warning);
        saveError(
            action: "app logic noti",
            error: e.toString(),
            stackTrace: s.toString(),
            proceso:
                "wait 200 miliseconds to mounted comunication detail when from notification",
            token: dashboardController.modules.token);
      }
      
      // ✅ Resetear variables de paginación al refrescar
      comunicationsPage = 1;
      noMoreComunications = false;
      
      loadingADrComunications.value = true;

      _logger.i("idPeriodo: ${dashboardController.representativeSelected!.idperiodo}");

      // get comunications to show in home
      var comunicationsToShowInHomeResponse = await cp.getComunications(
          idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          page: 1);
      if (comunicationsToShowInHomeResponse.ok) {
        comunicationsToShowInHome.value = comunicationsToShowInHomeResponse.datos!;
      } else {
        if (comunicationsToShowInHomeResponse.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: comunicationsToShowInHomeResponse.observacion);
        } else {
          showSnackBar(comunicationsToShowInHomeResponse.observacion, type: TypeSnackBar.warning);
        }
      }

      // get comunications to show in home
      var dontReadComunicationsResponse = await cp.getDontReadComunication(
          idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          //idPeriodo: dashboardController.representativeSelected!.idperiodo,
          //page: 1,
          token: dashboardController.modules.token);
      if (dontReadComunicationsResponse.ok) {
        dontReadComunications.value = dontReadComunicationsResponse.datos!;

        // sort by date desc
        dontReadComunications.sort(
            (a, b) => b.fechaComunicacion!.compareTo(a.fechaComunicacion!));
      } else {
        if (dontReadComunicationsResponse.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: dontReadComunicationsResponse.observacion);
        } else {
          showSnackBar(dontReadComunicationsResponse.observacion, type: TypeSnackBar.warning);
        }
      }
      // limit 5
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchDontReadComunications home repre",
          token: dashboardController.modules.token);
    }
    loadingADrComunications.value = false;
  }

  Future<void> fetchActivitiesPending() async {
    loadingActivities.value = true;
    try {
      var response = await app.getActivitiesPending(
          idPeriodo: dashboardController.representativeSelected!.idperiodo,
          idestudiante:
              dashboardController.representativeSelected!.idestudiante,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idMatricula: dashboardController.representativeSelected!.idmatricula,
          token: dashboardController.modules.token);
      if (response.ok == true) {
        pendingActivity.value = response.datos!;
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
          proceso: "fetchActivitiPending home repre",
          token: dashboardController.modules.token);
    }

    loadingActivities.value = false;
  }

  void addComunication(Comunication comunication) {
    comunicationsToShowInHome.insert(0, comunication);
  }

}
