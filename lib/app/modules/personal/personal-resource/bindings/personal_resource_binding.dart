import 'package:get/get.dart';

import '../controllers/personal_resource_controller.dart';

class PersonalResourceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalResourceController>(
      () => PersonalResourceController(rp: Get.find()),
    );
  }
}
