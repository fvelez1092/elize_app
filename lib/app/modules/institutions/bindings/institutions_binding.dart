import 'package:get/get.dart';

import '../controllers/institutions_controller.dart';

class InstitutionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InstitutionsController>(
      () => InstitutionsController(),
    );
  }
}
