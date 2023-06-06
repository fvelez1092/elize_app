import 'package:get/get.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';


class DashboardRoomClassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardRoomClassController>(
      () => DashboardRoomClassController(),
    );
  }
}
