import 'package:get/get.dart';

import '../controllers/comunications_controller.dart';

class ComunicationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ComunicationsController>(
      () => ComunicationsController(
          comunicationProvider: Get.find(),
          filterComunicationProvider: Get.find()),
    );
  }
}
