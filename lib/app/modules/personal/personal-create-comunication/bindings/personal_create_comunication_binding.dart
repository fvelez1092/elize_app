import 'package:elize/app/data/providers/personal/comunication/personal_comunication_receptors_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_create_comunication_controller.dart';

class PersonalCreateComunicationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalCreateComunicationController>(
      () => PersonalCreateComunicationController(rp: Get.put(PersonalComunicationReceptorsProvider()), pcp: Get.find()),
    );
  }
}
