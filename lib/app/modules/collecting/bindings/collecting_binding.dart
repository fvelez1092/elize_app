import 'package:get/get.dart';

import '../controllers/collecting_controller.dart';

class CollectingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CollectingController>(
      () => CollectingController( cp: Get.find(), ewp: Get.find(), mpp: Get.find()),
    );
  }
}
