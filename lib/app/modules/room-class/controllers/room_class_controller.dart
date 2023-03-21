import 'package:elize_app/app/data/models/class_room_response_model.dart';
import 'package:elize_app/app/data/providers/class_room_provider.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RoomClassController extends GetxController {
  RoomClassController({required this.cp});
  // navigator propio
  final refreshController = RefreshController(initialRefresh: false);

  ClassRoomProvider cp;

  final isLoading = false.obs;
  RxList<ClassRoom> list = <ClassRoom>[].obs;

  @override
  void onInit() async {
    super.onInit();
    await fetchRoomClass();
  }

  Future<void> fetchRoomClass() async {
    try {
      isLoading.value = true;
      var response = await cp.getClassRooms(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        list.value = response.datos;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
    // refreshController.loadComplete();
  }
}
