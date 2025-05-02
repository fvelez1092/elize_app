import 'package:elize/app/data/providers/personal/comunication/personal_comunication_chat_provider.dart';
import 'package:elize/app/modules/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
import 'package:get/get.dart';

class PersonalComunicationChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalComunicationChatController>(
      () => PersonalComunicationChatController(
        pcp: Get.put(PersonalComunicationChatProvider()),
        
      ),
       fenix: true
    );
  }
}
