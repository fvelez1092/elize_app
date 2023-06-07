import 'package:get/get.dart';

import '../controllers/room_class_task_controller.dart';

class RoomClassTaskBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomClassTaskController>(
      () => RoomClassTaskController(
        ap: Get.find()
      ),
    );
  }
}
