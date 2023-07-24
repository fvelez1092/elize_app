import 'package:get/get.dart';

import '../controllers/room_class_resource_controller.dart';

class RoomClassResourceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomClassResourceController>(
      () => RoomClassResourceController(
        rp: Get.find(),
      ),
    );
  }
}
