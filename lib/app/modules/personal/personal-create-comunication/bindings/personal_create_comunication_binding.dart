import 'package:elize/app/data/providers/personal/comunication/comunication_receptors_provider.dart';
import 'package:get/get.dart';

import '../controllers/personal_create_comunication_controller.dart';

class PersonalCreateComunicationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalCreateComunicationController>(
      () => PersonalCreateComunicationController(rp: Get.put(ComunicationReceptorsProvider()), pcp: Get.find()),
    );
  }
}
