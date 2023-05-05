import 'dart:async';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:elize/app/data/providers/resource_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/providers/activitie_provider.dart';
import 'package:elize/app/data/models/class_room_response_model.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ClassActivitiesController extends GetxController {
  ClassActivitiesController({required this.ap, required this.rp});

  ActivitieProvider ap;
  ResourseProvider rp;
  late ClassRoom classRoom;

  final isLoading = false.obs;
  final isLoadingR = false.obs;
  RxList<Activitie> listActivitiesActives = <Activitie>[].obs;

  RxList<Activitie> listActivitiesFinish = <Activitie>[].obs;

  RxList<Resource> listResourses = <Resource>[].obs;

  final refreshController = RefreshController(initialRefresh: false);
  final refreshControllerR = RefreshController(initialRefresh: false);

  int page = 1;
  int pageR = 1;

  final searchController = TextEditingController();
  Timer? _debounce;
  final searchControllerR = TextEditingController();
  Timer? _debounceR;
  // TIMER
  // Timer? timer;

  @override
  void onInit() {
    super.onInit();
    classRoom = Get.arguments as ClassRoom;
  }

  @override
  void onReady() {
    super.onReady();

    fetchActivities(isFirst: true);
    fetchResourses(isFirst: true);
  }

  Future<void> fetchActivities(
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
      var response = await ap.getActivitiesClass(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: classRoom.id,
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

  Future<void> fetchResourses(
      {bool isFirst = false, bool search = false}) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('No Tienes Conexión a Internet',
              type: TypeSnackBar.warning);
          refreshControllerR.refreshCompleted();
          return;
        }
      }
      if (refreshControllerR.isRefresh || isFirst) {
        pageR = 1;
        isLoadingR.value = true;
        // listResourses.clear();
      }
      isLoadingR.value = true;
      var response = await rp.getResourses(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: classRoom.id,
        page: pageR,
        search: searchControllerR.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos.isEmpty) {
          isLoadingR.value = false;
          if (search) {
            listResourses.clear();
          } else {
            refreshControllerR.refreshCompleted();
          }
          return refreshControllerR.loadNoData();
        }

        listResourses.value = response.datos;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (!isFirst) {
        showSnackBar(dontEthernet, type: TypeSnackBar.warning);
      }
    }
    isLoadingR.value = false;
    refreshControllerR.refreshCompleted();
    refreshControllerR.loadComplete();
    pageR++;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      fetchActivities(isFirst: true, search: true);
    });
  }

  void onSearchChangedR() {
    if (_debounceR?.isActive ?? false) _debounceR!.cancel();
    _debounceR = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      fetchResourses(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();

    fetchActivities(isFirst: true);
  }

  void clearSearchR() {
    searchControllerR.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();

    fetchResourses(isFirst: true);
  }
}
