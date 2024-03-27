import 'package:elize/app/data/providers/personal/student_pick_personal_provider.dart';
import 'package:get/get.dart';

import '../controllers/create_activity_controller.dart';

class CreateActivityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateActivityController>(
      () => CreateActivityController(ap: Get.find(), sppp: StudentPickPersonalProvider()),
    );
  }
}
