import 'package:get/get.dart';

import '../controllers/personal_comunication_controller.dart';

class PersonalComunicationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalComunicationController>(
      () => PersonalComunicationController(fp: Get.find(), pc: Get.find()),
    );
  }
}
