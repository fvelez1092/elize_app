import 'package:elize_app/app/data/providers/resource_provider.dart';
import 'package:get/get.dart';

import '../controllers/class_activities_controller.dart';

class ClassActivitiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ClassActivitiesController>(
      ClassActivitiesController(
          ap: Get.find(), rp: Get.put(ResourseProvider())),
    );
  }
}
