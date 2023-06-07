import 'package:elize/app/data/models/room_class_resume_response_model.dart';
import 'package:elize/app/data/providers/room_class_resume_provider.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:get/get.dart';

class RoomClassHomeController extends GetxController {
  RoomClassResumeProvider rcrp;
  RoomClassHomeController({required this.rcrp});

  final isLoading = false.obs;
  late RoomClassResume resume;
  @override
  void onInit() async {
    await fetchResume();
    super.onInit();
  }

  Future<void> fetchResume() async {
    try {
      isLoading.value = true;
      final response = await rcrp.getResume(
        idCurso: Get.find<DashboardRoomClassController>().classRoom.id,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        resume = response.datos![0];
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
      isLoading.value = false;
    } catch (e) {
      // print(e);
    }
  }
}
