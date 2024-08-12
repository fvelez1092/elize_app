import 'package:get/get.dart';

import '../controllers/acces_tipes_controller.dart';

class AccesTipesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccesTipesController>(
      () => AccesTipesController(),
    );
  }
}
