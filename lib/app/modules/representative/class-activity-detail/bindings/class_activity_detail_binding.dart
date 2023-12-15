import 'package:get/get.dart';

import '../controllers/class_activity_detail_controller.dart';

class ClassActivityDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassActivityDetailController>(
      () => ClassActivityDetailController(),
    );
  }
}
