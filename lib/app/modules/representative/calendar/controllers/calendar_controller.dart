import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/calendar_model_response.dart';
import 'package:elize/app/data/providers/representative/calendar_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class CalendarController extends GetxController {
  // refres controlller
  // final refreshController = RefreshController(initialRefresh: false);
  final isLoading = false.obs;
  CalendarProvider cp;
  final events = <Event>[].obs;

  CalendarController({required this.cp});

  @override
  void onInit() {
    super.onInit();
    fetchEvents(isFirst: true);
  }

  Future<void> fetchEvents({bool isFirst = false}) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('¡No tienes conexión a internet!',
              type: TypeSnackBar.warning);
          // refreshController.refreshCompleted();
          return;
        }
      }
      isLoading.value = true;
      var response = await cp.getEvents(
          idPediodo: dashboardController.representativeSelected!.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected!.idpersonaEstudiante,
          token: dashboardController.modules.token);
      if (response.ok == true) {
        events.value = response.datos;
        // events.value = [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
      // events = [];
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
          proceso: "fetchEvents calendar representative",
          token: dashboardController.modules.token);
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
  }
}
