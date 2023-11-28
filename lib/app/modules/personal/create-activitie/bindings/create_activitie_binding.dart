import 'package:elize/app/data/providers/personal/activitie_personal_provider.dart';
import 'package:elize/app/data/providers/personal/student_pick_personal_provider.dart';
import 'package:get/get.dart';

import '../controllers/create_activitie_controller.dart';

class CreateActivitieBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateActivitieController>(
      () => CreateActivitieController( app: ActivitiePersonalProvider(), sppp: StudentPickPersonalProvider()),
    );
  }
}
