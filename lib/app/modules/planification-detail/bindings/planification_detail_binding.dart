import 'package:get/get.dart';

import '../controllers/planification_detail_controller.dart';

class PlanificationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlanificationDetailController>(
      () => PlanificationDetailController(),
    );
  }
}
