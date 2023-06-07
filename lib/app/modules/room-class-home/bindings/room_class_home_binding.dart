import 'package:get/get.dart';

import '../controllers/room_class_home_controller.dart';

class RoomClassHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomClassHomeController>(
      () => RoomClassHomeController(
        rcrp: Get.find(),
      ),
    );
  }
}
