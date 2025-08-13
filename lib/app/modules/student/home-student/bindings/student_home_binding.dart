import 'package:get/get.dart';

import '../controllers/student_home_controller.dart';

class StudentHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentHomeController>(
      () => StudentHomeController(
          app: Get.find(), scp: Get.find(), totalHomeProvider: Get.find()),
    );
  }
}
