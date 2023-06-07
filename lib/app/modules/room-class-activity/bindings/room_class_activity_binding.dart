import 'package:get/get.dart';

import '../controllers/room_class_activity_controller.dart';

class RoomClassActivityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomClassActivityController>(
      () => RoomClassActivityController(),
    );
  }
}
