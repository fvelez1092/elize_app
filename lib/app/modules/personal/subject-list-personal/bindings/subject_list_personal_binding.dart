import 'package:get/get.dart';

import '../controllers/subject_list_personal_controller.dart';

class SubjectListPersonalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubjectListPersonalController>(
      () => SubjectListPersonalController(),
    );
  }
}
