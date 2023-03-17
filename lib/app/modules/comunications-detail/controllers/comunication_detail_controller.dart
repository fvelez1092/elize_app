import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize_app/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  @override
  void onInit() {
    comunication = Get.find<ComunicationsController>().comunicationSelected!;
    super.onInit();
  }
}
