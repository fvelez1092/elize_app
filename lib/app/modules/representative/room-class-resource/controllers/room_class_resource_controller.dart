import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/resource_response_model.dart';
import 'package:elize/app/data/providers/representative/resource_provider.dart';
import 'package:elize/app/modules/representative/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoomClassResourceController extends GetxController {
  ResourseProvider rp;

  RoomClassResourceController({required this.rp});

  final searchController2 = TextEditingController();

  ScrollController scrollController2 = ScrollController();

  Timer? _debounce2;

  final isLoading2 = false.obs;

  bool noMoreData2 = false;

  int page2 = 1;

  RxList<Resource> listActivitiesFinish = <Resource>[].obs;

  @override
  void onInit() {
    // classRoom = Get.arguments as ClassRoom;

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
  void onReady() async {
    super.onReady();
    fetchFinishTask(isFirst: true);
    // fetchResourses(isFirst: true);
  }

  Future<void> fetchFinishTask({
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
        page2 = 1;
        noMoreData2 = false;
      }
      isLoading2.value = true;
      var response = await rp.getResourses(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idClase: Get.find<DashboardRoomClassController>().classRoom.idClase,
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
          listActivitiesFinish.addAll(response.datos!);
        } else {
          if (isFirst) {
            listActivitiesFinish.value = [];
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
      // }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchFinishTask romm_class_resource repre",
          token: dashboardController.modules.token);
    }
    isLoading2.value = false;
    page2++;
  }

  void onSearchChanged2() {
    if (_debounce2?.isActive ?? false) _debounce2!.cancel();
    _debounce2 = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchFinishTask(isFirst: true, search: true);
    });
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
    // scrollController2.dispose();
    super.onClose();
  }
}
