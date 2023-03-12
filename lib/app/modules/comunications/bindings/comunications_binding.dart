import 'package:elize_app/app/data/providers/comunication_provider.dart';
import 'package:get/get.dart';

import '../controllers/comunications_controller.dart';

class ComunicationsBinding extends Bindings {
  @override
  void dependencies() {
   
    Get.lazyPut<ComunicationsController>(
      () => ComunicationsController(cp: Get.find()),
    );
  }
}
