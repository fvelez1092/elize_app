import 'package:elize/app/data/models/representative/justification_response_model.dart';
import 'package:get/get.dart';

class JustificationDetailController extends GetxController {
  List files = ["asd", "pol"];
  late Justification justi;

  @override
  void onInit() {
    justi = Get.arguments as Justification;
    super.onInit();
  }
}
