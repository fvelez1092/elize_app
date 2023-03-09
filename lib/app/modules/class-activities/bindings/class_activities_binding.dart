import 'package:get/get.dart';

import '../controllers/class_activities_controller.dart';

class ClassActivitiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassActivitiesController>(
      () => ClassActivitiesController(),
    );
  }
}
