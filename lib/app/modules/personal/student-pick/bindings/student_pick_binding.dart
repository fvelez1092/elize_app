import 'package:get/get.dart';

import '../controllers/student_pick_controller.dart';

class StudentPickBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentPickController>(
      () => StudentPickController(),
    );
  }
}
