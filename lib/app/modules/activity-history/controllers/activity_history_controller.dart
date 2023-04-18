import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:get/get.dart';

class ActivityHistoryController extends GetxController {
    late Activitie activitie;

  @override
  void onInit() {
    super.onInit();
    activitie = Get.arguments;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
