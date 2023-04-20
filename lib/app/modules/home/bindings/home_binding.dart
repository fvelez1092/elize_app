import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import 'package:elize/app/data/providers/modules_provider.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(modulesProvider: ModulesProvider(), app: Get.find() , cp: Get.find()),
    );
  }
}
