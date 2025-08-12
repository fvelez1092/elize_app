import 'package:get/get.dart';

import '../controllers/student_comunications_controller.dart';

class ComunicationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentComunicationsController>(
      () => StudentComunicationsController(scp: Get.find()),
    );
  }
}
