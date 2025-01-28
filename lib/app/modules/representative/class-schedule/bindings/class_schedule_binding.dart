import 'package:elize/app/data/providers/representative/class_schedule_provider.dart';
import 'package:get/get.dart';

import '../controllers/class_schedule_controller.dart';

class ClassScheduleBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ClassScheduleController>(
       ClassScheduleController(csp: Get.put( ClassScheduleProvider())),
    );
  }
}
