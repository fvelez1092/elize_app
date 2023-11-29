import 'package:get/get.dart';

import '../controllers/personal_activitie_controller.dart';

class PersonalActivitieBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalActivitieController>(
      () => PersonalActivitieController(),
    );
  }
}
