import 'dart:async';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/providers/resource_provider.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/providers/activitie_provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ClassActivitiesController extends GetxController {
  ActivitieProvider ap;
  ResourseProvider rp;
  ClassActivitiesController({required this.ap, required this.rp});

  final isActive = 0.obs;

  final searchController = TextEditingController();
  final searchController2 = TextEditingController();

  ScrollController scrollController = ScrollController();
  ScrollController scrollController2 = ScrollController();

  Timer? _debounce;
  Timer? _debounce2;

  final isLoading = false.obs;
  final isLoading2 = false.obs;

  bool noMoreData = false;
  bool noMoreData2 = false;

  int page = 1;
  int page2 = 1;

  RxList<Activitie> listActivitiesActives = <Activitie>[].obs;

  RxList<Activitie> listActivitiesFinish = <Activitie>[].obs;

  @override
  void onInit() {
    // classRoom = Get.arguments as ClassRoom;
    scrollController.addListener(() async {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (isLoading.value
            || noMoreData
            ) {
          return;
        }
        await fetchActiveTask();
      }
    });
    scrollController2.addListener(() async {
      if (scrollController2.position.pixels ==
          scrollController2.position.maxScrollExtent) {
        if (isLoading2.value
            || noMoreData2
            ) {
          return;
        }
        await fetchFinishTask();
      }
    });
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();

    fetchActiveTask(isFirst: true);
    fetchFinishTask(isFirst: true);
    // fetchResourses(isFirst: true);
  }

  @override
  void onClose() {
    scrollController.dispose();
    scrollController2.dispose();
    super.onClose();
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
          return;
        }
      }

      if (isFirst) {
        page = 1;
        noMoreData = false;
      }
      isLoading.value = true;
      var response = await ap.getActivitiesClass(
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.id,
        tipo: 1,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos.isNotEmpty) {
          if (page == 1) {
            listActivitiesActives.clear();
          }
          if (response.datos.length < 10) {
            noMoreData = true;
          }
          listActivitiesActives.addAll(response.datos);
        } else {
          if (search) {
            listActivitiesActives.value = [];
          }
          noMoreData = true;
        }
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
          return;
        }
      }

      if (isFirst) {
        page2 = 1;
        noMoreData2 = false;
      }
      isLoading2.value = true;
      var response = await ap.getActivitiesClass(
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.id,
        tipo: 2,
        page: page2,
        search: searchController2.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos.isNotEmpty) {
          if (page2 == 1) {
            listActivitiesFinish.clear();
          }
          if (response.datos.length < 10) {
            noMoreData2 = true;
          }
          listActivitiesFinish.addAll(response.datos);
        } else {
          if (search) {
            listActivitiesFinish.value = [];
          }
          noMoreData2 = true;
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
    page2++;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchActiveTask(isFirst: true, search: true);
    });
  }

  void onSearchChanged2() {
    if (_debounce2?.isActive ?? false) _debounce2!.cancel();
    _debounce2 = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchFinishTask(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchActiveTask(isFirst: true);
  }

  void clearSearch2() {
    searchController2.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchFinishTask(isFirst: true);
  }

  // Future<void> fetchResourses(
  //     {bool isFirst = false, bool search = false}) async {
  //   try {
  //     if (!isFirst) {
  //       final conecction = ConnectionSubscriptionController.to.status.value;
  //       if (conecction == ConnecctionStatus.offline) {
  //         showSnackBar('No Tienes Conexión a Internet',
  //             type: TypeSnackBar.warning);
  //         refreshControllerR.refreshCompleted();
  //         return;
  //       }
  //     }
  //     if (refreshControllerR.isRefresh || isFirst) {
  //       pageR = 1;
  //       isLoadingR.value = true;
  //       // listResourses.clear();
  //     }
  //     isLoadingR.value = true;
  //     var response = await rp.getResourses(
  //       idPediodo: dashboardController.representativeSelected.idperiodo,
  //       idEstudiante: dashboardController.representativeSelected.idestudiante,
  //       idPersonaEstudiante:
  //           dashboardController.representativeSelected.idpersonaEstudiante,
  //       idClase: classRoom.id,
  //       page: pageR,
  //       search: searchControllerR.text,
  //       token: dashboardController.modules.token,
  //     );
  //     if (response.ok) {
  //       if (response.datos.isEmpty) {
  //         isLoadingR.value = false;
  //         if (search) {
  //           listResourses.clear();
  //         } else {
  //           refreshControllerR.refreshCompleted();
  //         }
  //         return refreshControllerR.loadNoData();
  //       }

  //       listResourses.value = response.datos;
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print(e);
  //     }
  //     if (!isFirst) {
  //       showSnackBar(dontEthernet, type: TypeSnackBar.warning);
  //     }
  //   }
  //   isLoadingR.value = false;
  //   refreshControllerR.refreshCompleted();
  //   refreshControllerR.loadComplete();
  //   pageR++;
  // }

  // void onSearchChanged() {
  //   if (_debounce?.isActive ?? false) _debounce!.cancel();
  //   _debounce = Timer(const Duration(milliseconds: 1200), () {
  //     // Hacer la petición de búsqueda aquí
  //     fetchActiveActivities(isFirst: true, search: true);
  //   });
  // }

  // void onSearchChanged2() {
  //   if (_debounce2?.isActive ?? false) _debounce2!.cancel();
  //   _debounce2 = Timer(const Duration(milliseconds: 1200), () {
  //     // Hacer la petición de búsqueda aquí
  //     fetchFinishActivitie(isFirst: true, search: true);
  //   });
  // }

  // void onSearchChangedR() {
  //   if (_debounceR?.isActive ?? false) _debounceR!.cancel();
  //   _debounceR = Timer(const Duration(milliseconds: 1200), () {
  //     // Hacer la petición de búsqueda aquí
  //     fetchResourses(isFirst: true, search: true);
  //   });
  // }

  // void clearSearch() {
  //   searchController.clear();

  //   // clear focus and close keyboard
  //   Get.focusScope!.unfocus();

  //   fetchActiveActivities(isFirst: true);
  // }

  // void clearSearch2() {
  //   searchController2.clear();

  //   // clear focus and close keyboard
  //   Get.focusScope!.unfocus();

  //   fetchFinishActivitie(isFirst: true);
  // }

  // void clearSearchR() {
  //   searchControllerR.clear();

  //   // clear focus and close keyboard
  //   Get.focusScope!.unfocus();

  //   fetchResourses(isFirst: true);
  // }
}
