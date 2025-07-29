import 'package:get/get.dart';
import 'package:elize/app/data/providers/personal/comunication/personal_comunication_provider.dart';

import '../controllers/home_personal_controller.dart';

class HomePersonalBinding extends Bindings {
  @override
  void dependencies() {
    // Asegurar que PersonalComunicationProvider esté disponible
    Get.lazyPut<PersonalComunicationProvider>(
        () => PersonalComunicationProvider());

    Get.lazyPut<HomePersonalController>(
      () => HomePersonalController(
        hpp: Get.find(),
        pcp: Get.find(),
        //personalComunicationProvider: Get.find(),
      ),
    );
  }
}
