import 'dart:async';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/providers/task_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class TaskController extends GetxController {
  TaskProvider ap;

  TaskController({required this.ap});

  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  final searchController = TextEditingController();
  Timer? _debounce;
  final isLoading = false.obs;

  int page = 1;

  RxList<Activitie> listActivitiesActives = <Activitie>[].obs;

  RxList<Activitie> listActivitiesFinish = <Activitie>[].obs;

  @override
  void onInit() {
    fetchTask(isFirst: true);
    super.onInit();
  }

  Future<void> fetchTask(
      {bool isFirst = false, bool search = false}) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('No Tienes Conexión a Internet',
              type: TypeSnackBar.warning);
          refreshController.refreshCompleted();
          return;
        }
      }
      // know if refrescontroller is refreshing or loading more

      if (refreshController.isRefresh || isFirst) {
        page = 1;
        isLoading.value = true;
      }
      // isLoading.value = true;
      isLoading.value = true;
      var response = await ap.getTask(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        // idClase: classRoom.id,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        // separar las actividades activas de las finalizadas from response.datos.aulaVirtual.botonTrabajar
        if (response.datos.isEmpty) {
          isLoading.value = false;
          refreshController.refreshCompleted();
          if (search) {
            listActivitiesActives.clear();
            listActivitiesFinish.clear();
          } else {
            return refreshController.loadNoData();
          }
        }
        listActivitiesActives.value = response.datos
            .where((element) => element.aulaVirtual.botonTrabajar)
            .toList();
        listActivitiesFinish.value = response.datos
            .where((element) => !element.aulaVirtual.botonTrabajar)
            .toList();
        // print(listActivitiesActives);
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (!isFirst) {
        showSnackBar(dontEthernet, type: TypeSnackBar.warning);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
    refreshController.loadComplete();
    page++;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      fetchTask(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();

    fetchTask(isFirst: true);
  }
}
