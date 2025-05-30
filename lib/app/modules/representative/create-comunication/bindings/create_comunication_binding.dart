import 'package:elize/app/data/providers/personal/comunication/comunication_receptors_provider.dart';
import 'package:get/get.dart';

import '../controllers/create_comunication_controller.dart';

class CreateComunicationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateComunicationController>(
      () => CreateComunicationController(
          rp: Get.put(
            ComunicationReceptorsProvider(),
          ),
          cp: Get.find()),
    );
  }
}
