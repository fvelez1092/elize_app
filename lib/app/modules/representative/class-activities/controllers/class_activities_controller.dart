import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:elize/app/data/providers/representative/activitie_provider.dart';
import 'package:elize/app/data/providers/representative/resource_provider.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/representative/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

final logger = getLogger('ClassActivitiesController');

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
        if (isLoading.value || noMoreData) {
          return;
        }
        await fetchActiveTask();
      }
    });
    scrollController2.addListener(() async {
      if (scrollController2.position.pixels ==
          scrollController2.position.maxScrollExtent) {
        if (isLoading2.value || noMoreData2) {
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

  Future<void> fetchActiveTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // }

      if (isFirst) {
        page = 1;
        noMoreData = false;
      }
      isLoading.value = true;
      var response = await ap.getActivitiesClass(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.idClase,
        tipo: 1,
        page: page,
        search: searchController.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos!.isNotEmpty) {
          if (page == 1) {
            listActivitiesActives.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData = true;
          }
          listActivitiesActives.addAll(response.datos!);
        } else {
          if (isFirst) {
            listActivitiesActives.clear();
          }
          noMoreData = true;
        }
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getActiveTask activity repre",
          token: dashboardController.modules.token);
      // }
    }
    isLoading.value = false;
    page++;
  }

  Future<void> fetchFinishTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // }

      if (isFirst) {
        page2 = 1;
        noMoreData2 = false;
      }
      isLoading2.value = true;
      var response = await ap.getActivitiesClass(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.idClase,
        tipo: 2,
        page: page2,
        search: searchController2.text,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        if (response.datos!.isNotEmpty) {
          if (page2 == 1) {
            listActivitiesFinish.clear();
          }
          if (response.datos!.length < 10) {
            noMoreData2 = true;
          }
          // cambiarle la propiedad isEntregado a todos los elementos
          for (var element in response.datos!) {
            element.finalizado = true;
          }

          listActivitiesFinish.addAll(response.datos!);
        } else {
          if (isFirst) {
            listActivitiesFinish.clear();
          }
          noMoreData2 = true;
        }

        // print(listActivitiesActives);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e(e);
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchFinishTask activity repre",
          token: dashboardController.modules.token);
      // }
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

  @override
  void onClose() {
    // Temporalmente comentar dispose para prevenir referencias obsoletas
    // durante recreación de controladores en cambio de representado
    // scrollController.dispose();
    // scrollController2.dispose();
    super.onClose();
  }
}
