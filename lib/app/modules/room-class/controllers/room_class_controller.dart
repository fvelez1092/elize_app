import 'package:elize_app/app/data/models/class_room_response_model.dart';
import 'package:elize_app/app/data/providers/class_room_provider.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoomClassController extends GetxController {
  RoomClassController({required this.cp});
  // navigator propio
  final navigatorKey = GlobalKey<NavigatorState>();

  ClassRoomProvider cp;

  final isLoading = false.obs;
  List<ClassRoom> list = [];

  @override
  void onInit() async {
    super.onInit();
    await fetchRoomClass();
  }

  Future<void> fetchRoomClass() async {
    try {
      var response = await cp.getClassRooms(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idEstudiante: dashboardController.representativeSelected.idestudiante,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        list = response.datos;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    isLoading.value = false;
  }
}
