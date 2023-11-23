import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:get/get.dart';

import '../controllers/create_resource_controller.dart';

class CreateResourceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateResourceController>(
      () => CreateResourceController(rpp: ResourcePersonalProvider()),
    );
  }
}
