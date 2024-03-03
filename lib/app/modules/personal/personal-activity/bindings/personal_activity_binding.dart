import 'package:elize/app/data/providers/personal/activity_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_activity_controller.dart';

class PersonalActivitieBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalActivityController>(
      () => PersonalActivityController(ap: Get.put(ActivityProvider())),
    );
  }
}
