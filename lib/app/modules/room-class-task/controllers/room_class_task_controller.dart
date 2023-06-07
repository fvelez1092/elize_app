import 'dart:async';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/providers/task_provider.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RoomClassTaskController extends GetxController {
  TaskProvider ap;

  RoomClassTaskController({required this.ap});

  final isActive = 0.obs;

  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  final searchController = TextEditingController();
  final searchController2 = TextEditingController();
  RefreshController refreshController2 =
      RefreshController(initialRefresh: false);
  Timer? _debounce;
  Timer? _debounce2;
  final isLoading = false.obs;
  final isLoading2 = false.obs;

  int page = 1;
  int page2 = 1;

  RxList<Activitie> listActivitiesActives = <Activitie>[].obs;

  RxList<Activitie> listActivitiesFinish = <Activitie>[].obs;

  @override
  void onInit() {
    fetchActiveTask(isFirst: true);
    fetchFinishTask(isFirst: true);
    super.onInit();
  }

  Future<void> fetchActiveTask({
    bool isFirst = false,
    bool search = false,
  }) async {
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
        // idPediodo: dashboardController.representativeSelected.idperiodo,
        // idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.id,
        tipo: 1,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        // separar las actividades activas de las finalizadas from response.datos.aulaVirtual.botonTrabajar
        if (response.datos.isNotEmpty) {
          if (page == 1) {
            listActivitiesActives.clear();
          }
          isLoading.value = false;
          listActivitiesActives.addAll(response.datos);
          refreshController.refreshCompleted();
        } else {
          isLoading.value = false;
          if (search) {
            listActivitiesActives.value = [];
          } else {
            refreshController.refreshCompleted();
          return refreshController.loadNoData();
          }
        }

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

  Future<void> fetchFinishTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('No Tienes Conexión a Internet',
              type: TypeSnackBar.warning);
          refreshController2.refreshCompleted();
          return;
        }
      }
      // know if refrescontroller is refreshing or loading more

      if (refreshController2.isRefresh || isFirst) {
        page2 = 1;
        isLoading2.value = true;
      }
      // isLoading.value = true;
      isLoading2.value = true;
      var response = await ap.getTask(
        // idPediodo: dashboardController.representativeSelected.idperiodo,
        // idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.id,
        tipo: 2,
        page: page2,
        search: searchController2.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        // separar las actividades activas de las finalizadas from response.datos.aulaVirtual.botonTrabajar
        if (response.datos.isNotEmpty) {
          if (page2 == 1) {
            listActivitiesFinish.clear();
          }
          isLoading2.value = false;
          listActivitiesFinish.addAll(response.datos);
          refreshController2.refreshCompleted();
        } else {
          isLoading2.value = false;
          if (search) {
            listActivitiesFinish.value = [];
          } else {
            refreshController2.refreshCompleted();
            return refreshController2.loadNoData();
          }
        }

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
    isLoading2.value = false;
    refreshController2.refreshCompleted();
    refreshController2.loadComplete();
    page2++;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      if (isActive.value == 0) {
        fetchActiveTask(isFirst: true, search: true);
      } else {
        fetchFinishTask(isFirst: true, search: true);
      }
    });
  }
   void onSearchChanged2() {
    if (_debounce2?.isActive ?? false) _debounce2!.cancel();
    _debounce2 = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      // if (isActive.value == 0) {
      //   fetchActiveTask(isFirst: true, search: true);
      // } else {
        fetchFinishTask(isFirst: true, search: true);
      // }
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    if (isActive.value == 0) {
      fetchActiveTask(isFirst: true);
    } else {
      fetchFinishTask(isFirst: true);
    }
  }
  void clearSearch2() {
    searchController2.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    // if (isActive.value == 0) {
    //   fetchActiveTask(isFirst: true);
    // } else {
      fetchFinishTask(isFirst: true);
    // }
  }
}
