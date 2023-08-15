import 'package:get/get.dart';

import '../controllers/justification_detail_controller.dart';

class JustificationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JustificationDetailController>(
      () => JustificationDetailController(),
    );
  }
}
