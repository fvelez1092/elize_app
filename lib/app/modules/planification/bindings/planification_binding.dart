import 'package:get/get.dart';

import '../controllers/planification_controller.dart';

class PlanificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlanificationController>(
      () => PlanificationController(),
    );
  }
}
