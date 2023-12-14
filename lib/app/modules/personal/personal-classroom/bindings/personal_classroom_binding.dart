import 'package:get/get.dart';

import '../controllers/personal_classroom_controller.dart';

class PersonalClassRoomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalClassRoomController>(
      () => PersonalClassRoomController(),
    );
  }
}
