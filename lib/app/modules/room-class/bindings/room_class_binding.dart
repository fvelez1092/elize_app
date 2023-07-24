import 'package:get/get.dart';

import '../controllers/room_class_controller.dart';

class RoomClassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomClassController>(
      () => RoomClassController(
        cp: Get.find()
      ),
    );
  }
}
