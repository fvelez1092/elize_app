import 'package:elize/app/data/providers/representative/comunication_chat_provider.dart';
import 'package:get/get.dart';

import '../controllers/comunication_chat_controller.dart';

class ComunicationChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ComunicationChatController>(
       fenix: true,
      () =>
          ComunicationChatController(ccp: Get.put(ComunicationChatProvider())),
    );
  }
}
