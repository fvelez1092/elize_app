import 'package:get/get.dart';

import '../controllers/class_activity_resourse_detail_controller.dart';

class ClassActivityResourseDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassActivityResourseDetailController>(
      () => ClassActivityResourseDetailController(),
    );
  }
}
