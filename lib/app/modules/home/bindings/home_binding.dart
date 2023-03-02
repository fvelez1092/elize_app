import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import 'package:elize_app/app/data/providers/modules_provider.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(modulesProvider: ModulesProvider()),
    );
    
  }
}
