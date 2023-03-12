import 'package:get/get.dart';

import '../controllers/comunications_detail_controller.dart';

class ComunicationsDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ComunicationsDetailController>(
      () => ComunicationsDetailController(),
    );
  }
}
