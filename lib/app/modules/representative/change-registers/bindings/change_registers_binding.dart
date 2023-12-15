import 'package:elize/app/data/providers/representative/version_provider.dart';
import 'package:get/get.dart';

import '../controllers/change_registers_controller.dart';

class ChangeRegistersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChangeRegistersController>(
        () => ChangeRegistersController(vp: Get.put(VersionProvider())));
  }
}
