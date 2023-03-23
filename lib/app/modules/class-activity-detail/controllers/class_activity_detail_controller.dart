import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:get/get.dart';

class ClassActivityDetailController extends GetxController {
  late Activitie activitie;

  @override
  void onInit() {
    activitie = Get.arguments;
    super.onInit();
  }
}
