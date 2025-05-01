import 'package:elize/app/modules/personal/personal-comunication-detail/controllers/personal_comunication_detail_controller.dart';
import 'package:get/get.dart';

// import '../controllers/personal_comunication_detail_controller.dart';

class PersonalComunicationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalComunicationDetailController>(
      () => PersonalComunicationDetailController(pp: Get.find()),
    );
  }
}
