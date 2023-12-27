import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:get/get.dart';

import '../controllers/home_personal_controller.dart';

class HomePersonalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomePersonalController>(
      () => HomePersonalController(hpp: Get.find(), pcp: Get.find(), rpp: Get.put(ResourcePersonalProvider())),
    );
  }
}
