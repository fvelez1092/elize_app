import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/room_class_resume_response_model.dart';
import 'package:elize/app/data/providers/representative/room_class_resume_provider.dart';
import 'package:elize/app/modules/representative/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:get/get.dart';

class RoomClassHomeController extends GetxController {
  RoomClassResumeProvider rcrp;
  RoomClassHomeController({required this.rcrp});

  final isLoading = false.obs;
  RoomClassResume? resume;
  @override
  void onInit() async {
    await fetchResume();
    super.onInit();
  }

  Future<void> fetchResume() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      isLoading.value = true;
      final response = await rcrp.getResume(
        idCurso: Get.find<DashboardRoomClassController>().classRoom.idClase,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        resume = response.datos![0];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
      isLoading.value = false;
    } catch (e, s) {
      // print(e);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchResume room_class_home repre",
          token: dashboardController.modules.token);
    }
  }
}
