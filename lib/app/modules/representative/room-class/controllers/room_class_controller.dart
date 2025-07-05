import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/class_room_response_model.dart';
import 'package:elize/app/data/providers/representative/class_room_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class RoomClassController extends GetxController {
  RoomClassController({required this.cp});
  // navigator propio
  // final refreshController = RefreshController(initialRefresh: false);

  ClassRoomProvider cp;

  final isLoading = false.obs;
  RxList<ClassRoom> list = <ClassRoom>[].obs;

  @override
  void onReady() async {
    super.onReady();
    await fetchRoomClass(isFirst: true);
  }

  Future<void> fetchRoomClass({bool isFirst = false}) async {
    if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
    }
    try {
      isLoading.value = true;
      var response = await cp.getClassRooms(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        list.value = response.datos!;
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
      if (!isFirst) {
        showSnackBar(unexpectedError, type: TypeSnackBar.error);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchRoomClass room_class repre",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
    // refreshController.loadComplete();
  }
}
