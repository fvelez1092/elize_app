import 'package:get/get.dart';

import '../controllers/personal_create_comunication_controller.dart';

class PersonalCreateComunicationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalCreateComunicationController>(
      () => PersonalCreateComunicationController(),
    );
  }
}
