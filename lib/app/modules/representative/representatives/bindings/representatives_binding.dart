import 'package:get/get.dart';

import '../controllers/representatives_controller.dart';

class RepresentativesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RepresentativesController>(
      () => RepresentativesController(),
    );
  }
}
