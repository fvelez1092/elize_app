import 'package:elize/app/data/models/representative/activitie_response_model.dart';
import 'package:get/get.dart';

class ActivityHistoryController extends GetxController {
  late Activitie activitie;

  @override
  void onInit() {
    super.onInit();
    activitie = Get.arguments;
  }
}
