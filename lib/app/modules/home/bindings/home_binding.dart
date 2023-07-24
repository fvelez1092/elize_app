import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController( app: Get.find() , cp: Get.find(), totalHomeProvider: Get.find()),
    );
  }
}
