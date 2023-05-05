import 'package:elize/app/data/models/class_room_response_model.dart';
import 'package:elize/app/data/providers/class_room_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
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
  void onReady() async {
    super.onReady();
    await fetchRoomClass(isFirst: true);
  }

  Future<void> fetchRoomClass({bool isFirst = false}) async {
    if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('No Tienes Conexión a Internet',
            type: TypeSnackBar.warning);
        refreshController.refreshCompleted();
        return;
      }
    }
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
      else{
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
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
    // refreshController.loadComplete();
  }
}
