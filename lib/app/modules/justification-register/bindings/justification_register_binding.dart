import 'package:get/get.dart';

import '../controllers/justification_register_controller.dart';

class JustificationRegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JustificationRegisterController>(
      () => JustificationRegisterController(jp: Get.find()),
    );
  }
}
