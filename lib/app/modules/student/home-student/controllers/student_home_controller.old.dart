import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:elize/app/data/providers/representative/activitie_pending_provider.dart';
import 'package:elize/app/data/providers/representative/total_home_provider.dart';
import 'package:elize/app/data/providers/student/comunications/student_comunication_provider.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/student/comunications-detail/controllers/student_comunication_detail_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

class StudentHomeController extends GetxController {
  // ModulesProvider modulesProvider;
  ActivitiePendingProvider app;
  StudentComunicationProvider scp;
  TotalHomeProvider totalHomeProvider;
  // final refreshController = RefreshController(initialRefresh: false);
  final pendingActivity = <Activitie>[].obs;
  final dontReadComunications = <StudentComunication>[].obs;
  final totalDeuda = 0.0.obs;
  final totalTareas = 0.obs;
  bool more5 = false;
  final loadingActivities = false.obs;
  final loadingADrComunications = false.obs;
  final loadingTotal = false.obs;

  StudentHomeController({
    // required this.modulesProvider,
    required this.app,
    required this.scp,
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
      _logger.e(''' $e
      $s
      ''');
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
          while (!Get.isRegistered<StudentComunicationDetailController>()) {
            await Future.delayed(const Duration(milliseconds: 200));
            // si estoy cargando aguantarme hasta que termine de cargar
            if (Get.isRegistered<StudentComunicationDetailController>()) {
              while (Get.find<StudentComunicationDetailController>()
                  .isLoading
                  .value) {
                await Future.delayed(const Duration(milliseconds: 200));
              }
            }
          }
        }
      } catch (e, s) {
        showSnackBar(
            "eror al esperar a que termine de cargar detalle de comunicacion",
            type: TypeSnackBar.warning);
        saveError(
            action: "app logic noti",
            error: e.toString(),
            stackTrace: s.toString(),
            proceso:
                "wait 200 miliseconds to mounted comunication detail when from notification",
            token: dashboardController.modules.token);
      }
      loadingADrComunications.value = true;
      var response = await scp.getDontReadComunication(
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      if (response.ok) {
        dontReadComunications.value = response.datos!;
        // sort by date desc
        dontReadComunications.sort(
            (a, b) => b.fechaComunicacion!.compareTo(a.fechaComunicacion!));
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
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

  void addComunication(StudentComunication comunication) {
    dontReadComunications.insert(0, comunication);
  }
}
